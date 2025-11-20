class Surah {
  final int number;
  final String name;
  final String arabicName;
  final String englishName;
  final String revelationType;
  final int numberOfAyahs;

  Surah({
    required this.number,
    required this.name,
    required this.arabicName,
    required this.englishName,
    required this.revelationType,
    required this.numberOfAyahs,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      number: json['number'],
      name: json['name'],
      arabicName: json['arabicName'],
      englishName: json['englishName'],
      revelationType: json['revelationType'],
      numberOfAyahs: json['numberOfAyahs'],
    );
  }
}

class Juz {
  final int number;
  final String startSurah;
  final int startAyah;

  Juz({
    required this.number,
    required this.startSurah,
    required this.startAyah,
  });
}

class PrayerTime {
  final String name;
  final String time;
  bool hasAlarm;

  PrayerTime({required this.name, required this.time, this.hasAlarm = false});
}

class Ayah {
  final int number;
  final String arabicText;
  final String transliteration;
  final String translation;

  Ayah({
    required this.number,
    required this.arabicText,
    required this.transliteration,
    required this.translation,
  });
}
