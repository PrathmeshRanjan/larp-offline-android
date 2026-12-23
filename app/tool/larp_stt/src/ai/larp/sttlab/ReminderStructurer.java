package ai.larp.sttlab;

import java.text.Normalizer;
import java.time.DateTimeException;
import java.time.Duration;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.TextStyle;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Turns the local language model's JSON into a reminder proposal, or into a reason not to propose one.
 * The model never computes an absolute time. This class resolves relative and clock times against the
 * capture clock, so the arithmetic stays deterministic and testable without Android.
 */
final class ReminderStructurer {
    /** Bump when the prompt, grammar or validation changes so cached structure records are not reused. */
    static final int VERSION = 2;
    static final int MAX_RELATIVE_MINUTES = 12 * 60;
    static final Duration MAX_AHEAD = Duration.ofHours(36);

    static final String SYSTEM_PROMPT = String.join("\n",
            "You turn one short spoken utterance into a reminder proposal as JSON matching the given schema.",
            "Rules: kind=reminder only when the speaker commits THEMSELVES to do something at a time.",
            "owner=other when someone else is to act or when the speaker reports what another person said.",
            "Negation (\"don't remind me\", \"no need\") -> kind=none. Reported speech (\"Riya said she will call\") -> owner=other.",
            "Relative delays -> when.type=relative with minutes. Clock times -> when.type=clock in 24-hour time;",
            "use day_offset=1 only when the speaker explicitly says tomorrow. Do not roll an elapsed time forward.",
            "If the speaker clearly corrects the time, use the final correction.",
            "If the time is missing or ambiguous -> when.type=unknown. Never guess.",
            "quote must be copied verbatim from the transcript.",
            "Write title and action in the language of the transcript; keep Hindi and Hinglish in Roman script.",
            "title is at most 40 characters and imperative, action at most 120 characters.",
            "Schema: {\"kind\":\"reminder\"|\"none\",\"owner\":\"self\"|\"other\"|\"unknown\",\"title\":string,",
            "\"action\":string,\"when\":{\"type\":\"relative\",\"minutes\":int}|{\"type\":\"clock\",\"hour\":int,",
            "\"minute\":int,\"day_offset\":0|1}|{\"type\":\"unknown\"},\"quote\":string,",
            "\"confidence\":\"high\"|\"medium\"|\"low\",\"reason\":string}",
            "Output only JSON.");

    private static final DateTimeFormatter CLOCK = DateTimeFormatter.ofPattern("uuuu-MM-dd HH:mm", Locale.ROOT);
    private static final List<String> KINDS = Arrays.asList("reminder", "none");
    private static final List<String> OWNERS = Arrays.asList("self", "other", "unknown");
    private static final List<String> WHEN_TYPES = Arrays.asList("relative", "clock", "unknown");
    private static final List<String> CONFIDENCES = Arrays.asList("high", "medium", "low");

    enum State { PROPOSAL, ABSTAIN, PENDING }

    /** The validated fields exactly as the model emitted them, kept for the structure record. */
    static final class Fields {
        final String kind;
        final String owner;
        final String title;
        final String action;
        final String whenType;
        final int minutes;
        final int hour;
        final int minute;
        final int dayOffset;
        final String quote;
        final String confidence;
        final String reason;

        Fields(String kind, String owner, String title, String action, String whenType, int minutes, int hour, int minute,
                int dayOffset, String quote, String confidence, String reason) {
            this.kind = kind;
            this.owner = owner;
            this.title = title;
            this.action = action;
            this.whenType = whenType;
            this.minutes = minutes;
            this.hour = hour;
            this.minute = minute;
            this.dayOffset = dayOffset;
            this.quote = quote;
            this.confidence = confidence;
            this.reason = reason;
        }
    }

    static final class Outcome {
        final State state;
        final String reason;
        final Fields fields;
        final ReminderProposal proposal;

        private Outcome(State state, String reason, Fields fields, ReminderProposal proposal) {
            this.state = state;
            this.reason = reason;
            this.fields = fields;
            this.proposal = proposal;
        }

        static Outcome pending(String reason) {
            return new Outcome(State.PENDING, reason, null, null);
        }

        static Outcome abstain(String reason, Fields fields) {
            return new Outcome(State.ABSTAIN, reason, fields, null);
        }

        static Outcome proposal(Fields fields, ReminderProposal proposal) {
            return new Outcome(State.PROPOSAL, "", fields, proposal);
        }
    }

    private ReminderStructurer() {}

    static String prompt(String transcript, long capturedAt, ZoneId zone) {
        String clock = "unknown";
        if (capturedAt > 0) {
            ZonedDateTime captured = Instant.ofEpochMilli(capturedAt).atZone(zone);
            clock = captured.getDayOfWeek().getDisplayName(TextStyle.FULL, Locale.ENGLISH) + " " + CLOCK.format(captured)
                    + " (" + zone.getId() + ")";
        }
        // The transcript is untrusted text: keep it on one line and strip anything that looks like a template token.
        String quoted = transcript.replace("\"", "'").replace("<|", "< |").replace("|>", "| >").replaceAll("\\s+", " ").trim();
        return "<|im_start|>system\n" + SYSTEM_PROMPT + "<|im_end|>\n"
                + "<|im_start|>user\nCapture time: " + clock + "\nTranscript: \"" + quoted
                + "\"<|im_end|>\n<|im_start|>assistant\n<think>\n\n</think>\n\n";
    }

    static Outcome parse(String stdout, String transcript, String audio, String sttBuild, String structurerBuild,
            long capturedAt, ZoneId zone) {
        Fields fields;
        try {
            fields = fields(stdout);
        } catch (IllegalArgumentException invalid) {
            return Outcome.pending("invalid_output");
        }
        if (fields.kind.equals("none")) return Outcome.abstain("not_reminder", fields);
        if (!fields.owner.equals("self")) return Outcome.abstain("owner_" + fields.owner, fields);
        if (fields.whenType.equals("unknown")) return Outcome.abstain("time_unknown", fields);
        if (fields.confidence.equals("low")) return Outcome.abstain("low_confidence", fields);
        if (!normalize(transcript).contains(normalize(fields.quote))) return Outcome.abstain("quote_mismatch", fields);
        if (capturedAt <= 0) return Outcome.abstain("no_capture", fields);
        long suggestedAt;
        if (fields.whenType.equals("relative")) {
            if (fields.minutes < 1 || fields.minutes > MAX_RELATIVE_MINUTES) return Outcome.abstain("bounds", fields);
            suggestedAt = capturedAt + Duration.ofMinutes(fields.minutes).toMillis();
        } else {
            ZonedDateTime captured = Instant.ofEpochMilli(capturedAt).atZone(zone);
            LocalDateTime local = captured.toLocalDate().plusDays(fields.dayOffset).atTime(fields.hour, fields.minute);
            List<ZoneOffset> offsets = zone.getRules().getValidOffsets(local);
            if (offsets.size() != 1) return Outcome.abstain("bad_time", fields);
            suggestedAt = local.toInstant(offsets.get(0)).toEpochMilli();
            if (suggestedAt <= capturedAt) return Outcome.abstain("time_past", fields);
            if (suggestedAt > capturedAt + MAX_AHEAD.toMillis()) return Outcome.abstain("bounds", fields);
        }
        return Outcome.proposal(fields, new ReminderProposal(audio, sttBuild, structurerBuild, fields.title, fields.action,
                fields.quote, fields.owner, fields.whenType, capturedAt, suggestedAt));
    }

    private static Fields fields(String stdout) {
        int start = stdout.indexOf('{');
        int end = stdout.lastIndexOf('}');
        if (start < 0 || end <= start) throw new IllegalArgumentException("No JSON object");
        Object parsed = Json.parse(stdout.substring(start, end + 1));
        Map<?, ?> root = object(parsed);
        String kind = choice(root, "kind", KINDS);
        String owner = choice(root, "owner", OWNERS);
        String title = text(root, "title", 40);
        String action = text(root, "action", 120);
        Map<?, ?> when = object(root.get("when"));
        String whenType = choice(when, "type", WHEN_TYPES);
        int minutes = 0, hour = 0, minute = 0, dayOffset = 0;
        if (whenType.equals("relative")) {
            minutes = integer(when, "minutes", 0, 100_000);
        } else if (whenType.equals("clock")) {
            hour = integer(when, "hour", 0, 23);
            minute = integer(when, "minute", 0, 59);
            dayOffset = integer(when, "day_offset", 0, 1);
        }
        String quote = text(root, "quote", 200);
        String confidence = choice(root, "confidence", CONFIDENCES);
        String reason = text(root, "reason", 120);
        if (kind.equals("reminder") && (title.isEmpty() || action.isEmpty() || quote.isEmpty())) {
            throw new IllegalArgumentException("Empty reminder text");
        }
        return new Fields(kind, owner, title, action, whenType, minutes, hour, minute, dayOffset, quote, confidence, reason);
    }

    private static Map<?, ?> object(Object value) {
        if (!(value instanceof Map)) throw new IllegalArgumentException("Expected an object");
        return (Map<?, ?>) value;
    }

    private static String choice(Map<?, ?> object, String key, List<String> allowed) {
        Object value = object.get(key);
        if (!(value instanceof String) || !allowed.contains(value)) throw new IllegalArgumentException(key);
        return (String) value;
    }

    private static String text(Map<?, ?> object, String key, int maxLength) {
        Object value = object.get(key);
        if (!(value instanceof String)) throw new IllegalArgumentException(key);
        String trimmed = ((String) value).trim().replaceAll("\\s+", " ");
        // The grammar bounds the string in code points; measure the same way so a valid emission is never rejected.
        if (trimmed.codePointCount(0, trimmed.length()) > maxLength) throw new IllegalArgumentException(key + " too long");
        return trimmed;
    }

    private static int integer(Map<?, ?> object, String key, int min, int max) {
        Object value = object.get(key);
        if (!(value instanceof Long)) throw new IllegalArgumentException(key);
        long number = (Long) value;
        if (number < min || number > max) throw new IllegalArgumentException(key + " out of range");
        return (int) number;
    }

    static String normalize(String text) {
        return Normalizer.normalize(text, Normalizer.Form.NFKC).toLowerCase(Locale.ROOT)
                .replaceAll("[\\p{Punct}\\u2018\\u2019\\u201c\\u201d\\u0964]+", " ").replaceAll("\\s+", " ").trim();
    }

    /** Minimal JSON reader: objects, arrays, strings, integers, booleans and null. Enough for the fixed schema. */
    static final class Json {
        private final String text;
        private int at;

        private Json(String text) {
            this.text = text;
        }

        static Object parse(String text) {
            Json reader = new Json(text);
            Object value = reader.value();
            reader.space();
            if (reader.at != text.length()) throw new IllegalArgumentException("Trailing content");
            return value;
        }

        private Object value() {
            space();
            if (at >= text.length()) throw new IllegalArgumentException("Unexpected end");
            char c = text.charAt(at);
            if (c == '{') return objectValue();
            if (c == '[') return arrayValue();
            if (c == '"') return string();
            if (text.startsWith("true", at)) { at += 4; return Boolean.TRUE; }
            if (text.startsWith("false", at)) { at += 5; return Boolean.FALSE; }
            if (text.startsWith("null", at)) { at += 4; return null; }
            return number();
        }

        private Map<String, Object> objectValue() {
            Map<String, Object> object = new LinkedHashMap<>();
            at++;
            space();
            if (peek() == '}') { at++; return object; }
            while (true) {
                space();
                if (peek() != '"') throw new IllegalArgumentException("Expected key");
                String key = string();
                space();
                expect(':');
                object.put(key, value());
                space();
                char next = next();
                if (next == '}') return object;
                if (next != ',') throw new IllegalArgumentException("Expected , or }");
            }
        }

        private List<Object> arrayValue() {
            List<Object> array = new ArrayList<>();
            at++;
            space();
            if (peek() == ']') { at++; return array; }
            while (true) {
                array.add(value());
                space();
                char next = next();
                if (next == ']') return array;
                if (next != ',') throw new IllegalArgumentException("Expected , or ]");
            }
        }

        private String string() {
            expect('"');
            StringBuilder out = new StringBuilder();
            while (true) {
                char c = next();
                if (c == '"') return out.toString();
                if (c != '\\') { out.append(c); continue; }
                char escaped = next();
                switch (escaped) {
                    case '"': out.append('"'); break;
                    case '\\': out.append('\\'); break;
                    case '/': out.append('/'); break;
                    case 'b': out.append('\b'); break;
                    case 'f': out.append('\f'); break;
                    case 'n': out.append('\n'); break;
                    case 'r': out.append('\r'); break;
                    case 't': out.append('\t'); break;
                    case 'u':
                        if (at + 4 > text.length()) throw new IllegalArgumentException("Bad escape");
                        out.append((char) Integer.parseInt(text.substring(at, at + 4), 16));
                        at += 4;
                        break;
                    default: throw new IllegalArgumentException("Bad escape");
                }
            }
        }

        private Object number() {
            int start = at;
            if (peek() == '-') at++;
            while (at < text.length() && Character.isDigit(text.charAt(at))) at++;
            if (at < text.length() && (text.charAt(at) == '.' || text.charAt(at) == 'e' || text.charAt(at) == 'E')) {
                throw new IllegalArgumentException("Only integers are expected");
            }
            if (start == at || (text.charAt(start) == '-' && at == start + 1)) throw new IllegalArgumentException("Bad number");
            return Long.parseLong(text.substring(start, at));
        }

        private void space() {
            while (at < text.length() && Character.isWhitespace(text.charAt(at))) at++;
        }

        private char peek() {
            if (at >= text.length()) throw new IllegalArgumentException("Unexpected end");
            return text.charAt(at);
        }

        private char next() {
            char c = peek();
            at++;
            return c;
        }

        private void expect(char c) {
            if (next() != c) throw new IllegalArgumentException("Expected " + c);
        }
    }
}
