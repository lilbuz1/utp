import '../models/surah.dart';

class QuranData {
  static List<Surah> getSurahs() {
    return [
      Surah(
        number: 1,
        name: 'Al-Fatihah',
        arabicName: 'الفَاتِحَة',
        englishName: 'The Opening',
        revelationType: 'MEKAH',
        numberOfAyahs: 7,
      ),
      Surah(
        number: 2,
        name: 'Al-Baqarah',
        arabicName: 'البَقَرَة',
        englishName: 'The Cow',
        revelationType: 'MADINAH',
        numberOfAyahs: 286,
      ),
      Surah(
        number: 3,
        name: "Ali 'Imran",
        arabicName: 'آل عِمرَان',
        englishName: 'Family of Imran',
        revelationType: 'MADINAH',
        numberOfAyahs: 200,
      ),
      Surah(
        number: 4,
        name: "An-Nisa'",
        arabicName: 'النِّسَاء',
        englishName: 'The Women',
        revelationType: 'MADINAH',
        numberOfAyahs: 176,
      ),
      Surah(
        number: 5,
        name: "Al-Ma'idah",
        arabicName: 'المَائدة',
        englishName: 'The Table',
        revelationType: 'MADINAH',
        numberOfAyahs: 120,
      ),
      Surah(
        number: 6,
        name: "Al-An'am",
        arabicName: 'الأنعَام',
        englishName: 'The Cattle',
        revelationType: 'MEKAH',
        numberOfAyahs: 165,
      ),
      Surah(
        number: 7,
        name: "Al-A'raf",
        arabicName: 'الأعرَاف',
        englishName: 'The Heights',
        revelationType: 'MEKAH',
        numberOfAyahs: 206,
      ),
      Surah(
        number: 8,
        name: 'Al-Anfal',
        arabicName: 'الأنفَال',
        englishName: 'The Spoils of War',
        revelationType: 'MADINAH',
        numberOfAyahs: 75,
      ),
      Surah(
        number: 9,
        name: 'At-Taubah',
        arabicName: 'التوبَة',
        englishName: 'The Repentance',
        revelationType: 'MADINAH',
        numberOfAyahs: 129,
      ),
      Surah(
        number: 10,
        name: 'Yunus',
        arabicName: 'يُونس',
        englishName: 'Jonah',
        revelationType: 'MEKAH',
        numberOfAyahs: 109,
      ),
    ];
  }

  static List<Juz> getJuzList() {
    return [
      Juz(number: 1, startSurah: 'Al-Fatihah', startAyah: 1),
      Juz(number: 2, startSurah: 'Al-Baqarah', startAyah: 142),
      Juz(number: 3, startSurah: 'Al-Baqarah', startAyah: 253),
      Juz(number: 4, startSurah: "Ali 'Imran", startAyah: 92),
      Juz(number: 5, startSurah: "An-Nisa'", startAyah: 24),
      Juz(number: 6, startSurah: "An-Nisa'", startAyah: 148),
      Juz(number: 7, startSurah: "Al-Ma'idah", startAyah: 83),
      Juz(number: 8, startSurah: "Al-An'am", startAyah: 111),
      Juz(number: 9, startSurah: "Al-A'raf", startAyah: 88),
      Juz(number: 10, startSurah: 'Al-Anfal', startAyah: 41),
    ];
  }

  static List<PrayerTime> getPrayerTimes() {
    return [
      PrayerTime(name: 'Imsak', time: '04:10'),
      PrayerTime(name: 'Subuh', time: '04:20'),
      PrayerTime(name: 'Terbit', time: '05:33'),
      PrayerTime(name: 'Dzuhur', time: '11:47'),
      PrayerTime(name: 'Ashar', time: '14:58'),
      PrayerTime(name: 'Maghrib', time: '17:54'),
      PrayerTime(name: 'Isya', time: '19:04'),
    ];
  }

  static List<Ayah> getAyahsForSurah(int surahNumber) {
    // Data for Al-Fatihah (Surah 1)
    if (surahNumber == 1) {
      return [
        Ayah(
          number: 1,
          arabicText: 'بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ ۝١۝',
          transliteration: 'bismillaahir-rohmaanir-rohiim',
          translation: 'Dengan menyebut nama Allah Yang Maha Pengasih lagi Maha Penyayang.',
        ),
        Ayah(
          number: 2,
          arabicText: 'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ ۝٢۝',
          transliteration: 'al-hamdu lillaahi robbil-\'aalamiin',
          translation: 'Segala puji bagi Allah, Tuhan seluruh alam.',
        ),
        Ayah(
          number: 3,
          arabicText: 'ٱلرَّحْمَٰنِ ٱلرَّحِيمِ ۝٣۝',
          transliteration: 'ar-rohmaanir-rohiim',
          translation: 'Yang Maha Pengasih, Maha Penyayang.',
        ),
        Ayah(
          number: 4,
          arabicText: 'مَٰلِكِ يَوْمِ ٱلدِّينِ ۝٤۝',
          transliteration: 'maaliki yaumid-diin',
          translation: 'Pemilik hari pembalasan.',
        ),
        Ayah(
          number: 5,
          arabicText: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ ۝٥۝',
          transliteration: 'iyyaaka na\'budu wa iyyaaka nasta\'iin',
          translation: 'Hanya kepada Engkaulah kami menyembah dan hanya kepada Engkaulah kami mohon pertolongan.',
        ),
        Ayah(
          number: 6,
          arabicText: 'ٱهْدِنَا ٱلصِّرَٰطَ ٱلْمُسْتَقِيمَ ۝٦۝',
          transliteration: 'ihdhinash-shiroothol-mustaqiim',
          translation: 'Tunjukilah kami jalan yang lurus,',
        ),
        Ayah(
          number: 7,
          arabicText: 'صِرَٰطَ ٱلَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ ٱلْمَغْضُوبِ عَلَيْهِمْ وَلَا ٱلضَّآلِّينَ ۝٧۝',
          transliteration: 'shiroothollażiina an\'amta \'alaihim ghoiril-maghdhuubi \'alaihim wa ladh-dhooolliiin',
          translation: '(yaitu) jalan orang-orang yang telah Engkau beri nikmat kepadanya; bukan (jalan) mereka yang dimurkai, dan bukan (pula jalan) mereka yang sesat.',
        ),
      ];
    }
    
    // Return empty list for other surahs (can be expanded later)
    return [];
  }
}