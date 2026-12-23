package ai.larp.sttlab;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Writes Devanagari in the everyday Roman spelling people use for Hinglish ("दो घंटे बाद" becomes
 * "do ghante baad"). Sherpa cannot select Tara's mixed-code mode, so Hindi speech arrives in Devanagari;
 * this restores the Roman transcript the lab's Hinglish flow expects. Latin text, digits and punctuation
 * pass through. The spelling is deterministic: long aa/ii/uu are doubled only for aa, and the inherent
 * vowel is dropped at the end of a word and between a vowel-consonant and a consonant-vowel (VC_CV),
 * the usual Hindi schwa-deletion pattern.
 */
final class Romanizer {
    /** Bump when the spelling rules change; it is part of the speech model build identity. */
    static final int VERSION = 1;

    private static final Map<Character, String> CONSONANTS = new HashMap<>();
    private static final Map<Character, String> VOWELS = new HashMap<>();
    private static final Map<Character, String> SIGNS = new HashMap<>();
    private static final Map<Character, String> NUKTA = new HashMap<>();
    private static final char VIRAMA = '्';
    private static final char NUKTA_SIGN = '़';

    static {
        String[][] consonants = {
            {"क", "k"}, {"ख", "kh"}, {"ग", "g"}, {"घ", "gh"}, {"ङ", "n"},
            {"च", "ch"}, {"छ", "chh"}, {"ज", "j"}, {"झ", "jh"}, {"ञ", "n"},
            {"ट", "t"}, {"ठ", "th"}, {"ड", "d"}, {"ढ", "dh"}, {"ण", "n"},
            {"त", "t"}, {"थ", "th"}, {"द", "d"}, {"ध", "dh"}, {"न", "n"},
            {"प", "p"}, {"फ", "f"}, {"ब", "b"}, {"भ", "bh"}, {"म", "m"},
            {"य", "y"}, {"र", "r"}, {"ल", "l"}, {"व", "v"}, {"श", "sh"},
            {"ष", "sh"}, {"स", "s"}, {"ह", "h"}, {"ळ", "l"},
            {"क़", "q"}, {"ख़", "kh"}, {"ग़", "g"}, {"ज़", "z"}, {"ड़", "r"}, {"ढ़", "rh"}, {"फ़", "f"}, {"य़", "y"},
        };
        for (String[] pair : consonants) {
            if (pair[0].length() == 1) CONSONANTS.put(pair[0].charAt(0), pair[1]);
        }
        // Base letter followed by the nukta sign.
        NUKTA.put('क', "q");
        NUKTA.put('ख', "kh");
        NUKTA.put('ग', "g");
        NUKTA.put('ज', "z");
        NUKTA.put('ड', "r");
        NUKTA.put('ढ', "rh");
        NUKTA.put('फ', "f");
        NUKTA.put('य', "y");
        String[][] vowels = {
            {"अ", "a"}, {"आ", "aa"}, {"इ", "i"}, {"ई", "i"}, {"उ", "u"}, {"ऊ", "u"}, {"ऋ", "ri"},
            {"ए", "e"}, {"ऐ", "ai"}, {"ओ", "o"}, {"औ", "au"}, {"ऑ", "o"}, {"ऍ", "e"},
        };
        for (String[] pair : vowels) VOWELS.put(pair[0].charAt(0), pair[1]);
        String[][] signs = {
            {"ा", "aa"}, {"ि", "i"}, {"ी", "i"}, {"ु", "u"}, {"ू", "u"}, {"ृ", "ri"},
            {"े", "e"}, {"ै", "ai"}, {"ो", "o"}, {"ौ", "au"}, {"ॉ", "o"}, {"ॅ", "e"},
        };
        for (String[] pair : signs) SIGNS.put(pair[0].charAt(0), pair[1]);
    }

    private Romanizer() {
    }

    /** True when the text holds any Devanagari letter. */
    static boolean hasDevanagari(String text) {
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c >= 'ऀ' && c <= 'ॿ') return true;
        }
        return false;
    }

    static String romanize(String text) {
        if (!hasDevanagari(text)) return text;
        StringBuilder out = new StringBuilder();
        int i = 0;
        while (i < text.length()) {
            char c = text.charAt(i);
            if (isDevanagariLetter(c)) {
                int end = i;
                while (end < text.length() && isDevanagariWordChar(text.charAt(end))) end++;
                out.append(word(text.substring(i, end)));
                i = end;
            } else if (c >= '०' && c <= '९') {
                out.append((char) ('0' + (c - '०')));
                i++;
            } else if (c == '।' || c == '॥') {
                out.append('.');
                i++;
            } else {
                out.append(c);
                i++;
            }
        }
        return out.toString();
    }

    private static boolean isDevanagariLetter(char c) {
        return CONSONANTS.containsKey(c) || VOWELS.containsKey(c);
    }

    private static boolean isDevanagariWordChar(char c) {
        return isDevanagariLetter(c) || SIGNS.containsKey(c) || c == VIRAMA || c == NUKTA_SIGN
                || c == 'ं' || c == 'ँ' || c == 'ः';
    }

    /** One syllable: a consonant (or none, for an independent vowel), its vowel, and a trailing nasal. */
    private static final class Syllable {
        final String consonant;
        String vowel;
        final boolean inherent;
        String nasal = "";

        Syllable(String consonant, String vowel, boolean inherent) {
            this.consonant = consonant;
            this.vowel = vowel;
            this.inherent = inherent;
        }
    }

    private static String word(String word) {
        List<Syllable> syllables = new ArrayList<>();
        int i = 0;
        while (i < word.length()) {
            char c = word.charAt(i);
            if (VOWELS.containsKey(c)) {
                syllables.add(new Syllable("", VOWELS.get(c), false));
                i++;
            } else if (CONSONANTS.containsKey(c)) {
                String consonant = CONSONANTS.get(c);
                i++;
                if (i < word.length() && word.charAt(i) == NUKTA_SIGN) {
                    consonant = NUKTA.getOrDefault(c, consonant);
                    i++;
                }
                if (i < word.length() && word.charAt(i) == VIRAMA) {
                    syllables.add(new Syllable(consonant, "", false));
                    i++;
                } else if (i < word.length() && SIGNS.containsKey(word.charAt(i))) {
                    syllables.add(new Syllable(consonant, SIGNS.get(word.charAt(i)), false));
                    i++;
                } else {
                    syllables.add(new Syllable(consonant, "a", true));
                }
            } else if (c == 'ं' || c == 'ँ') {
                if (!syllables.isEmpty()) syllables.get(syllables.size() - 1).nasal = "n";
                i++;
            } else if (c == 'ः') {
                if (!syllables.isEmpty()) syllables.get(syllables.size() - 1).nasal = "h";
                i++;
            } else {
                i++;
            }
        }
        deleteSchwas(syllables);
        StringBuilder out = new StringBuilder();
        for (Syllable s : syllables) out.append(s.consonant).append(s.vowel).append(s.nasal);
        return out.toString();
    }

    private static void deleteSchwas(List<Syllable> syllables) {
        int last = syllables.size() - 1;
        // Word-final inherent vowel is silent, except in a one-letter word ("न" stays "na").
        if (last > 0) {
            Syllable end = syllables.get(last);
            if (end.inherent && end.nasal.isEmpty()) end.vowel = "";
        }
        // VC_CV: an inherent vowel between a voiced syllable and a consonant-vowel syllable is silent.
        for (int k = last - 1; k >= 1; k--) {
            Syllable s = syllables.get(k);
            Syllable before = syllables.get(k - 1);
            Syllable after = syllables.get(k + 1);
            if (s.inherent && s.nasal.isEmpty() && !s.vowel.isEmpty() && !before.vowel.isEmpty()
                    && !after.consonant.isEmpty() && !after.vowel.isEmpty()) {
                s.vowel = "";
            }
        }
    }
}
