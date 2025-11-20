import 'package:flutter/material.dart';
import '../models/surah.dart';
import '../data/quran_data.dart';

class SurahDetailScreen extends StatefulWidget {
  final Surah surah;

  const SurahDetailScreen({super.key, required this.surah});

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  String selectedTab = 'Pembukaan';

  @override
  Widget build(BuildContext context) {
    final ayahs = QuranData.getAyahsForSurah(widget.surah.number);

    return Scaffold(
      backgroundColor: const Color(0xFF1E5355),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E5355),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: ClipOval(
        child: Image.asset(
          'lib/assets/logow.jpg',
          fit: BoxFit.cover,
        ),
      ),
    ),
            const SizedBox(width: 12),
            Text(
              'Juz ${widget.surah.number}',
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.expand_more, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.download, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Navigation tabs
          Container(
            color: const Color(0xFF1E5355),
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem('2. Al-Baqarah', false),
                _buildNavItem('1. Al-Fatihah', true),
              ],
            ),
          ),
          // Header with ornament
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFF5F5E8),
              image: DecorationImage(
                image: AssetImage('assets/images/ornament_header.png'),
                fit: BoxFit.cover,
                opacity: 0.3,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildTabButton('Mekah', selectedTab == 'Mekah'),
                  _buildTabButton('Pembukaan', selectedTab == 'Pembukaan'),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFF8B7355),
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '7\nAyat',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF8B7355),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Ayah list
          Expanded(
            child: Container(
              color: const Color(0xFFF5F5E8),
              child: ListView.builder(
                padding: const EdgeInsets.all(0),
                itemCount: ayahs.length,
                itemBuilder: (context, index) {
                  return _buildAyahItem(ayahs[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(String text, bool isCenter) {
    return Text(
      text,
      style: TextStyle(
        color: isCenter ? Colors.white : Colors.white60,
        fontSize: 14,
        fontWeight: isCenter ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildTabButton(String text, bool isSelected) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedTab = text;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4A9B9E) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF8B7355), width: 1.5),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF8B7355),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildAyahItem(Ayah ayah) {
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ayah number and Arabic text
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ayah number in ornament
              Container(
                width: 35,
                height: 35,
                margin: const EdgeInsets.only(right: 12),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/ayah_ornament.png'),
                    fit: BoxFit.contain,
                  ),
                ),
                child: Center(
                  child: Text(
                    '${ayah.number}',
                    style: const TextStyle(
                      color: Color(0xFF8B7355),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              // Arabic text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      ayah.arabicText,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 28,
                        height: 2.0,
                        color: Colors.black87,
                      ),
                    ),
                    if (ayah.number >
                        1) // Don't show bismillah number for ayah 1
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '۝${ayah.number}۝',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Transliteration
          Text(
            ayah.transliteration,
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xFF4A9B9E),
              fontWeight: FontWeight.w500,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 8),
          // Indonesian translation
          Text(
            ayah.translation,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey.shade700,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
