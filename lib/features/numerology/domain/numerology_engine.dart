import 'package:astro_numina/features/numerology/domain/numerology_profile.dart';

class NumerologyEngine {
  static const Map<String, int> _pythagorean = {
    'A': 1, 'J': 1, 'S': 1,
    'B': 2, 'K': 2, 'T': 2,
    'C': 3, 'L': 3, 'U': 3,
    'D': 4, 'M': 4, 'V': 4,
    'E': 5, 'N': 5, 'W': 5,
    'F': 6, 'O': 6, 'X': 6,
    'G': 7, 'P': 7, 'Y': 7,
    'H': 8, 'Q': 8, 'Z': 8,
    'I': 9, 'R': 9,
  };
  static const Set<String> _vowels = {'A', 'E', 'I', 'O', 'U'};
  static const Map<int, String> planets = {
    1: 'Sun', 2: 'Moon', 3: 'Jupiter', 4: 'Rahu/Uranus', 5: 'Mercury',
    6: 'Venus', 7: 'Ketu/Neptune', 8: 'Saturn', 9: 'Mars',
  };
  static const Map<int, String> colors = {
    1: 'Gold', 2: 'Pearl White', 3: 'Yellow', 4: 'Electric Blue', 5: 'Green',
    6: 'Pink', 7: 'Violet', 8: 'Navy Blue', 9: 'Red',
  };

  NumerologyProfile calculate(NumerologyInput input, {DateTime? today}) {
    final now = today ?? DateTime.now();
    final lifePath = reduceDigits('${input.dateOfBirth.day}${input.dateOfBirth.month}${input.dateOfBirth.year}');
    final destiny = _nameNumber(input.fullName, includeVowels: true, includeConsonants: true);
    final soulUrge = _nameNumber(input.fullName, includeVowels: true, includeConsonants: false);
    final personality = _nameNumber(input.fullName, includeVowels: false, includeConsonants: true);
    final driver = reduceNumber(input.dateOfBirth.day);
    final conductor = lifePath;
    final personalYear = reduceNumber(input.dateOfBirth.day + input.dateOfBirth.month + now.year);
    final mobileDigits = _digits(input.mobileNumber);
    final mobileTotal = mobileDigits.fold<int>(0, (a, b) => a + b);
    final loShu = _loShu(input.dateOfBirth);
    final missing = [for (var n = 1; n <= 9; n++) if ((loShu[n] ?? 0) == 0) n];
    final repeated = {for (final e in loShu.entries) if (e.value > 1) e.key: e.value};
    final partnerLifePath = input.partnerDateOfBirth == null
        ? null
        : reduceDigits('${input.partnerDateOfBirth!.day}${input.partnerDateOfBirth!.month}${input.partnerDateOfBirth!.year}');
    final compatibility = partnerLifePath == null ? null : compatibilityScore(lifePath, partnerLifePath);

    return NumerologyProfile(
      lifePath: lifePath,
      destiny: destiny,
      soulUrge: soulUrge,
      personality: personality,
      maturity: reduceNumber(lifePath + destiny),
      personalYear: personalYear,
      driver: driver,
      conductor: conductor,
      kua: kuaNumber(input.dateOfBirth.year, gender: input.gender),
      mobileTotal: mobileTotal,
      mobileRoot: reduceNumber(mobileTotal),
      loShuGrid: loShu,
      missingNumbers: missing,
      repeatedNumbers: repeated,
      planetaryInfluences: {for (var n = 1; n <= 9; n++) n: planets[n]!},
      luckyNumbers: {lifePath, destiny, driver, personalYear}.toList()..sort(),
      luckyColors: {colors[lifePath]!, colors[destiny]!, colors[driver]!}.toList(),
      luckyDates: _luckyDates(now, {lifePath, destiny, driver}),
      compatibilityScore: compatibility,
    );
  }

  static int reduceDigits(String source) => reduceNumber(_digits(source).fold<int>(0, (a, b) => a + b));

  static int reduceNumber(int value) {
    final master = {11, 22, 33};
    var n = value.abs();
    while (n > 9 && !master.contains(n)) {
      n = n.toString().split('').fold<int>(0, (a, b) => a + int.parse(b));
    }
    return n;
  }

  static int kuaNumber(int birthYear, {String? gender}) {
    final yearRoot = reduceDigits(birthYear.toString());
    final normalized = gender?.toLowerCase();
    var kua = normalized == 'female' ? reduceNumber(yearRoot + 4) : reduceNumber(11 - yearRoot);
    if (kua == 5) kua = normalized == 'female' ? 8 : 2;
    return kua;
  }

  static int compatibilityScore(int a, int b) {
    final distance = (a - b).abs();
    final harmonicPairs = {'1-3', '1-5', '2-6', '3-9', '4-8', '5-7', '6-9'};
    final pair = [a, b]..sort();
    if (a == b) return 92;
    if (harmonicPairs.contains('${pair[0]}-${pair[1]}')) return 86;
    return (78 - distance * 6).clamp(35, 78).toInt();
  }

  static List<int> _digits(String source) => RegExp(r'\d').allMatches(source).map((m) => int.parse(m.group(0)!)).where((d) => d != 0).toList();

  static int _nameNumber(String fullName, {required bool includeVowels, required bool includeConsonants}) {
    final chars = fullName.toUpperCase().replaceAll(RegExp('[^A-Z]'), '').split('');
    final sum = chars.fold<int>(0, (total, char) {
      final isVowel = _vowels.contains(char);
      if ((isVowel && includeVowels) || (!isVowel && includeConsonants)) {
        return total + (_pythagorean[char] ?? 0);
      }
      return total;
    });
    return reduceNumber(sum);
  }

  static Map<int, int> _loShu(DateTime dob) {
    final counts = {for (var n = 1; n <= 9; n++) n: 0};
    for (final digit in _digits('${dob.day.toString().padLeft(2, '0')}${dob.month.toString().padLeft(2, '0')}${dob.year}')) {
      counts[digit] = (counts[digit] ?? 0) + 1;
    }
    return counts;
  }

  static List<int> _luckyDates(DateTime now, Set<int> roots) {
    return [for (var day = 1; day <= DateTime(now.year, now.month + 1, 0).day; day++) if (roots.contains(reduceNumber(day))) day];
  }
}
