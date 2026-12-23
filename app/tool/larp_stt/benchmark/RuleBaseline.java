package ai.larp.sttlab;

/** Calls the original medicine rule at the pinned pre-Qwen revision. */
public final class RuleBaseline {
    public static void main(String[] args) {
        if (args.length != 2) throw new IllegalArgumentException("Expected capture epoch milliseconds and transcript");
        long capturedAt = Long.parseLong(args[0]);
        if (capturedAt <= 0) throw new IllegalArgumentException("Expected a positive capture timestamp");
        if (args[1].isEmpty()) {
            System.out.println("no_speech");
            return;
        }
        ReminderPolicy.Proposal proposal = ReminderPolicy.propose("", "", args[1], capturedAt);
        System.out.println(proposal == null ? "abstained" : "proposed\t" + proposal.suggestedAt);
    }
}
