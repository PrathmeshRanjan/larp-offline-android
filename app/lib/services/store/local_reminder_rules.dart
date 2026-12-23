/// Conservative baseline for a single self-directed reminder with a relative time.
abstract final class LocalReminderRules {
  static const build = 'rules@relative-1';
  static const version = 1;

  static const _number = r'(\d{1,3}|one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|'
      r'ek|do|teen|char|chaar|paanch|chhe|saat|aath|nau|das|gyarah|barah|'
      r'एक|दो|तीन|चार|पाँच|पांच|छह|सात|आठ|नौ|दस|ग्यारह|बारह|[०-९]{1,3})';
  static const _unit = r'(minutes?|hours?|minat|ghant[ae]|मिनट|घंट[ाे])';
  static final _english = RegExp(
      r'^remind me to (call [a-z]+(?: [a-z]+){0,4}|take (?:my |the )?medicine|email the report|pay the electricity bill) in ' +
          _number +
          r' ' +
          _unit +
          r'$',
      caseSensitive: false);
  static final _hindi = RegExp(r'^(?:mujhe |मुझे )?' +
      _number +
      r' ' +
      _unit +
      r' (?:baad (?:dawai|davaai|dava|dawa) leni hai|बाद (?:दवाई|दवा) लेनी है)$');
  static final _correction = RegExp(r'^[ ,]*(?:actually|sorry),? in ' + _number + r' ' + _unit + r'$');
  static final _ambiguousAction = RegExp(
      r'\b(?:and|or|not|never|rather|then|unless|if|today|tomorrow|later|for|at|before|after|instead|maybe|remind)\b',
      caseSensitive: false);
  static const _numbers = [
    ['', 'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten', 'eleven', 'twelve'],
    ['', 'ek', 'do', 'teen', 'char', 'paanch', 'chhe', 'saat', 'aath', 'nau', 'das', 'gyarah', 'barah'],
    ['', 'एक', 'दो', 'तीन', 'चार', 'पाँच', 'छह', 'सात', 'आठ', 'नौ', 'दस', 'ग्यारह', 'बारह'],
  ];

  static ({String action, int minutes})? parse(String text) {
    // Bound the grammar to one short sentence. Preserve the original quote in the producer.
    if (text.length > 240) return null;
    final sentence = text.trim().replaceFirst(RegExp(r'[.!।]$'), '').replaceAll(RegExp(r'\s+'), ' ');
    final parts = sentence.split(RegExp(r'[,.;] *(?=(?:actually|sorry)[ ,])', caseSensitive: false));
    if (parts.length > 2) return null;
    final english = _english.firstMatch(parts.first);
    if (english != null) {
      final action = english[1]!;
      if (_ambiguousAction.hasMatch(action) || action.runes.length > 40) return null;
      final correction = parts.length == 2 ? _correction.firstMatch(parts.last.toLowerCase()) : null;
      if (parts.length == 2 && correction == null) return null;
      final minutes =
          _minutes((correction?[1] ?? english[2]!).toLowerCase(), (correction?[2] ?? english[3]!).toLowerCase());
      if (minutes == null) return null;
      return (action: action[0].toUpperCase() + action.substring(1), minutes: minutes);
    }
    if (parts.length != 1) return null;
    final hindi = _hindi.firstMatch(sentence.toLowerCase());
    final minutes = hindi == null ? null : _minutes(hindi[1]!, hindi[2]!);
    if (minutes == null) return null;
    final action = sentence.contains('लेनी है') ? 'दवाई लें' : 'Dawai leni hai';
    return (action: action, minutes: minutes);
  }

  static int? _minutes(String number, String unit) {
    final digits =
        String.fromCharCodes(number.runes.map((rune) => rune >= 0x966 && rune <= 0x96f ? rune - 0x936 : rune));
    var amount = int.tryParse(digits);
    if (amount == null) {
      final word = switch (number) { 'chaar' => 'char', 'पांच' => 'पाँच', _ => number };
      for (final language in _numbers) {
        final value = language.indexOf(word);
        if (value > 0) {
          amount = value;
          break;
        }
      }
    }
    if (amount == null || amount <= 0) return null;
    final hours = unit.startsWith('hour') || unit.startsWith('ghant') || unit.startsWith('घंट');
    final minutes = amount * (hours ? 60 : 1);
    return minutes <= 720 ? minutes : null;
  }
}
