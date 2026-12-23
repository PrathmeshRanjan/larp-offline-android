package ai.larp.sttlab;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Stream;

public final class StructureStoreTest {
    private static final String AUDIO = new String(new char[64]).replace('\0', 'a');
    private static final String STT = new String(new char[64]).replace('\0', 'b');
    private static final String QWEN = new String(new char[64]).replace('\0', 'c');
    private static final String OTHER_QWEN = new String(new char[64]).replace('\0', 'd');
    private static final ZoneId ZONE = ZoneId.of("Asia/Kolkata");
    private static final long CAPTURED = time("2026-12-01T14:10");
    private static final String TRANSCRIPT = "Remind me to call Riya in two hours.";
    private static final String PROPOSAL_JSON = "{\"kind\":\"reminder\",\"owner\":\"self\",\"title\":\"Call Riya\","
            + "\"action\":\"Call Riya back\",\"when\":{\"type\":\"relative\",\"minutes\":120},\"quote\":\"call Riya in two hours\","
            + "\"confidence\":\"high\",\"reason\":\"clear self commitment\"}";
    private static final String ABSTAIN_JSON = PROPOSAL_JSON.replace("\"owner\":\"self\"", "\"owner\":\"other\"");

    public static void main(String[] args) throws Exception {
        Path root = Paths.get(args[0]);
        StructureStore store = new StructureStore(root);

        StructureStore.Record missing = run(store, QWEN, prompt -> StructureStore.Output.pending("missing"));
        require(missing.pending() && missing.reason.equals("missing") && !missing.reused, "missing model stays pending");
        require(new StructureStore(root).status(AUDIO, STT, QWEN).reason.equals("missing"), "pending survives restart");

        try {
            run(store, QWEN, prompt -> {
                throw new IllegalStateException("simulated process interruption");
            });
            throw new AssertionError("expected interruption");
        } catch (IllegalStateException expected) {
            require(store.status(AUDIO, STT, QWEN).reason.equals("interrupted"), "recoverable state recorded before the run");
        }

        StructureStore.Record invalid = run(store, QWEN, prompt -> StructureStore.Output.completed("garbage", 10));
        require(invalid.pending() && invalid.reason.equals("invalid_output"), "unparseable output is retryable");

        AtomicInteger invocations = new AtomicInteger();
        StructureStore.Runner model = prompt -> {
            invocations.incrementAndGet();
            require(prompt.contains(TRANSCRIPT) && prompt.contains("2026-12-01 14:10"), "runner receives the built prompt");
            return StructureStore.Output.completed(PROPOSAL_JSON, 31_000);
        };
        StructureStore.Record structured = run(store, QWEN, model);
        require(!structured.pending() && structured.reason.isEmpty() && !structured.reused, "valid output finalizes");
        ReminderProposal proposal = structured.proposal();
        require(proposal != null && proposal.suggestedAt == time("2026-12-01T16:10") && proposal.title.equals("Call Riya"),
                "record yields the resolved proposal");
        require(proposal.action.equals("Call Riya back") && proposal.structurerBuild.equals(QWEN) && proposal.sttBuild.equals(STT),
                "proposal carries both model builds");
        require(structured.elapsedMillis == 31_000 && structured.zone.equals("Asia/Kolkata"), "timing and zone recorded");

        StructureStore reopened = new StructureStore(root);
        StructureStore.Record again = run(reopened, QWEN, model);
        require(again.reused && invocations.get() == 1, "final structure is reused without running the model");
        ReminderProposal restored = again.proposal();
        require(restored != null && restored.suggestedAt == proposal.suggestedAt && restored.quote.equals(proposal.quote)
                && restored.owner.equals("self") && restored.whenType.equals("relative") && restored.capturedAt == CAPTURED,
                "proposal round-trips through the record");
        require(count(root.resolve("structures")) == 1, "one record per audio, transcript build and structurer build");

        StructureStore.Record other = run(reopened, OTHER_QWEN, prompt -> StructureStore.Output.completed(ABSTAIN_JSON, 5));
        require(!other.pending() && other.reason.equals("owner_other") && other.proposal() == null, "abstention is final");
        require(other.fields != null && other.fields.title.equals("Call Riya"), "abstention keeps the model's fields");
        require(run(reopened, OTHER_QWEN, prompt -> {
            throw new AssertionError("final abstention must not rerun");
        }).reused, "abstention is reused");
        require(count(root.resolve("structures")) == 2, "structurer builds have distinct records");

        String fixture = AUDIO.replace('a', 'f');
        StructureStore.Record noCapture = reopened.run(fixture, STT, "Remind me to call the office.", 0, ZONE, QWEN,
                prompt -> StructureStore.Output.completed(PROPOSAL_JSON.replace("call Riya in two hours", "call the office"), 5));
        require(!noCapture.pending() && noCapture.reason.equals("no_capture") && noCapture.proposal() == null
                && noCapture.suggestedAt == 0, "fixture clips structure but cannot schedule");
        require(reopened.status(fixture, STT, QWEN).fields.action.equals("Call Riya back"), "fixture fields persisted");

        StructureStore.Record withClock = reopened.run(fixture, STT, TRANSCRIPT, CAPTURED, ZONE, QWEN, model);
        require(withClock.proposal() != null && !withClock.reused, "new capture clock invalidates prior abstention");

        String clockTimeJson = PROPOSAL_JSON.replace("{\"type\":\"relative\",\"minutes\":120}",
                "{\"type\":\"clock\",\"hour\":18,\"minute\":0,\"day_offset\":0}");
        StructureStore.Record inOriginalZone = reopened.run(fixture, STT, TRANSCRIPT, CAPTURED, ZONE, OTHER_QWEN,
                prompt -> StructureStore.Output.completed(clockTimeJson, 5));
        require(inOriginalZone.proposal() != null && inOriginalZone.suggestedAt == time("2026-12-01T18:00"),
                "wall-clock time resolves in the saved zone");

        require(reopened.status(AUDIO, STT, new String(new char[64]).replace('\0', 'e')) == null, "unknown build has no record");
        try {
            reopened.status("short", STT, QWEN);
            throw new AssertionError("invalid identity accepted");
        } catch (IllegalArgumentException expected) {
            // identity is validated before touching storage
        }
        System.out.println("StructureStore passed: pending reasons, interruption, invalid output, reuse, abstention, fixtures");
    }

    private static StructureStore.Record run(StructureStore store, String build, StructureStore.Runner runner) throws Exception {
        return store.run(AUDIO, STT, TRANSCRIPT, CAPTURED, ZONE, build, runner);
    }

    private static long count(Path path) throws Exception {
        try (Stream<Path> items = Files.list(path)) {
            return items.count();
        }
    }

    private static long time(String local) {
        return ZonedDateTime.parse(local + ":00+05:30[Asia/Kolkata]").toInstant().toEpochMilli();
    }

    private static void require(boolean condition, String behavior) {
        if (!condition) throw new AssertionError(behavior);
    }
}
