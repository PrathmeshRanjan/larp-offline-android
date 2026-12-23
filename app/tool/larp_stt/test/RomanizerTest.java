package ai.larp.sttlab;

/** Host test for the Devanagari-to-Hinglish spelling used for Tara transcripts. */
public final class RomanizerTest {
    public static void main(String[] args) {
        check("दो घंटे", "do ghante");
        check("दो घंटे बाद दवाई लेनी है।", "do ghante baad davaai leni hai.");
        check("मुझे शाम को ऑफिस कॉल करना है", "mujhe shaam ko ofis kol karnaa hai");
        check("कल सुबह दस बजे याद दिलाना", "kal subah das baje yaad dilaanaa");
        check("समझना", "samajhnaa");
        check("ज़रूर", "zarur");
        check("पाँच मिनट", "paanch minat");
        check("न", "na");
        check("Remind me in दो घंटे", "Remind me in do ghante");
        check("call at ६:१५", "call at 6:15");
        check("Remind me to call the office.", "Remind me to call the office.");
        System.out.println("Romanizer passed: Hindi reminders, schwa deletion, nukta, nasal, mixed and Latin text");
    }

    private static void check(String input, String expected) {
        String actual = Romanizer.romanize(input);
        if (!actual.equals(expected)) throw new AssertionError(input + " -> " + actual + " (expected " + expected + ")");
    }
}
