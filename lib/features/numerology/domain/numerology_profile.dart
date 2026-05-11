class NumerologyInput {
  const NumerologyInput({
    required this.fullName,
    required this.dateOfBirth,
    required this.mobileNumber,
    this.gender,
    this.partnerName,
    this.partnerDateOfBirth,
    this.locale = 'en',
  });

  final String fullName;
  final DateTime dateOfBirth;
  final String mobileNumber;
  final String? gender;
  final String? partnerName;
  final DateTime? partnerDateOfBirth;
  final String locale;
}

class NumerologyProfile {
  const NumerologyProfile({
    required this.lifePath,
    required this.destiny,
    required this.soulUrge,
    required this.personality,
    required this.maturity,
    required this.personalYear,
    required this.driver,
    required this.conductor,
    required this.kua,
    required this.mobileTotal,
    required this.mobileRoot,
    required this.loShuGrid,
    required this.missingNumbers,
    required this.repeatedNumbers,
    required this.planetaryInfluences,
    required this.luckyNumbers,
    required this.luckyColors,
    required this.luckyDates,
    required this.compatibilityScore,
  });

  final int lifePath;
  final int destiny;
  final int soulUrge;
  final int personality;
  final int maturity;
  final int personalYear;
  final int driver;
  final int conductor;
  final int kua;
  final int mobileTotal;
  final int mobileRoot;
  final Map<int, int> loShuGrid;
  final List<int> missingNumbers;
  final Map<int, int> repeatedNumbers;
  final Map<int, String> planetaryInfluences;
  final List<int> luckyNumbers;
  final List<String> luckyColors;
  final List<int> luckyDates;
  final int? compatibilityScore;
}
