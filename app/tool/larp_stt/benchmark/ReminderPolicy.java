package ai.larp.sttlab;

import java.text.Normalizer;
import java.time.Duration;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** The lab supports one narrow, explicit self-reminder about taking medicine. */
final class ReminderPolicy {
    private static final String NUMBER = "([\\p{L}\\p{M}\\p{Nd}]+)";
    private static final String UNIT = "(minutes?|hours?|ghant[ae]|मिनट|घंट[ाे]|घण्ट[ाे])";
    private static final Pattern ENGLISH = Pattern.compile(
            "^(?:remind me to |i need to )?take (?:my |the )?medicine (?:in|after) " + NUMBER + " " + UNIT + "$");
    private static final Pattern HINGLISH = Pattern.compile(
            "^" + NUMBER + " " + UNIT + " baad (?:dawai|dava|davaai|dawa) leni hai$");
    private static final Pattern HINDI = Pattern.compile(
            "^" + NUMBER + " " + UNIT + " बाद (?:दवाई|दवा) लेनी है$");
    private static final Pattern CORRECTION = Pattern.compile(
            "^(.+?)[,.।;] +(?:sorry|actually|nahi|नहीं)[, ]+((?:(?:in|after) )?"
                    + NUMBER + " " + UNIT + "(?: baad| बाद)?)$");
    private static final Pattern NEW_DELAY = Pattern.compile(
            "^(?:(?:in|after) )?" + NUMBER + " " + UNIT + "(?: baad| बाद)?$");
    private static final String[] ENGLISH_NUMBERS = {
        "", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve"
    };
    private static final String[] HINGLISH_NUMBERS = {
        "", "ek", "do", "teen", "char", "paanch", "chhe", "saat", "aath", "nau", "das", "gyarah", "barah"
    };
    private static final String[] HINDI_NUMBERS = {
        "", "एक", "दो", "तीन", "चार", "पाँच", "छह", "सात", "आठ", "नौ", "दस", "ग्यारह", "बारह"
    };

    static final class Proposal {
        final String audio;
        final String modelBuild;
        final String quote;
        final long capturedAt;
        final long suggestedAt;

        Proposal(String audio, String modelBuild, String quote, long capturedAt, long suggestedAt) {
            this.audio = audio;
            this.modelBuild = modelBuild;
            this.quote = quote;
            this.capturedAt = capturedAt;
            this.suggestedAt = suggestedAt;
        }
    }

    static Proposal propose(String audio, String modelBuild, String quote, long capturedAt) {
        if (capturedAt <= 0) return null;
        String normalized = Normalizer.normalize(quote, Normalizer.Form.NFKC)
                .toLowerCase(Locale.ROOT).trim().replaceFirst("[.!।]+$", "").replaceAll("\\s+", " ");
        Duration delay = directDelay(normalized);
        Matcher correction = CORRECTION.matcher(normalized);
        if (correction.matches() && directDelay(correction.group(1)) != null) {
            Matcher revised = NEW_DELAY.matcher(correction.group(2));
            if (revised.matches()) delay = delay(revised.group(1), revised.group(2));
        }
        return delay == null ? null : new Proposal(audio, modelBuild, quote, capturedAt, capturedAt + delay.toMillis());
    }

    private static Duration directDelay(String text) {
        for (Pattern pattern : new Pattern[]{ENGLISH, HINGLISH, HINDI}) {
            Matcher request = pattern.matcher(text);
            if (request.matches()) return delay(request.group(1), request.group(2));
        }
        return null;
    }

    private static Duration delay(String number, String unit) {
        int amount = number(number);
        boolean hours = unit.startsWith("hour") || unit.startsWith("ghant")
                || unit.startsWith("घंट") || unit.startsWith("घण्ट");
        if (amount <= 0 || amount > (hours ? 12 : 720)) return null;
        return hours ? Duration.ofHours(amount) : Duration.ofMinutes(amount);
    }

    private static int number(String token) {
        for (String[] words : new String[][]{ENGLISH_NUMBERS, HINGLISH_NUMBERS, HINDI_NUMBERS}) {
            for (int i = 1; i < words.length; i++) {
                if (words[i].equals(token)) return i;
            }
        }
        try {
            return Integer.parseInt(token);
        } catch (NumberFormatException unknown) {
            return -1;
        }
    }
}
