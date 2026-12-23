package ai.larp.sttlab;

/** A reviewable reminder suggestion. It is data only: nothing is scheduled until the ledger records an approval. */
final class ReminderProposal {
    final String audio;
    final String sttBuild;
    final String structurerBuild;
    final String title;
    final String action;
    final String quote;
    final String owner;
    final String whenType;
    final long capturedAt;
    final long suggestedAt;

    ReminderProposal(String audio, String sttBuild, String structurerBuild, String title, String action, String quote,
            String owner, String whenType, long capturedAt, long suggestedAt) {
        this.audio = audio;
        this.sttBuild = sttBuild;
        this.structurerBuild = structurerBuild;
        this.title = title;
        this.action = action;
        this.quote = quote;
        this.owner = owner;
        this.whenType = whenType;
        this.capturedAt = capturedAt;
        this.suggestedAt = suggestedAt;
    }
}
