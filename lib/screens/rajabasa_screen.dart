import 'package:flutter/material.dart';
import '../data/quran_data.dart';
import '../models/surah.dart';

class RajabasaScreen extends StatefulWidget {
  const RajabasaScreen({super.key});

  @override
  State<RajabasaScreen> createState() => _RajabasaScreenState();
}

class _RajabasaScreenState extends State<RajabasaScreen> {
  List<PrayerTime> prayerTimes = QuranData.getPrayerTimes();
  int currentPrayerIndex = 5; // Maghrib highlighted

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E5355),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E5355),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Rajabasa',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.location_on, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Header with date
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  '29 Rabiul Akhir 1447H',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '22 Oktober 2025',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                // Countdown to Maghrib
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4AF7A).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.access_time, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Menuju Waktu Maghrib',
                        style: TextStyle(
                          color: Color(0xFFD4AF7A),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '± 52 menit lagi',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                // Location and Qiblat button
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on, color: Colors.white, size: 16),
                    SizedBox(width: 4),
                    Text(
                      'Rajabasa, Bandar Lampung - Indonesia',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.explore, size: 18),
                      SizedBox(width: 8),
                      Text('QIBLAT'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Prayer times list
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF5F5F0),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 16),
                itemCount: prayerTimes.length,
                separatorBuilder: (context, index) => const Divider(
                  height: 1,
                  color: Colors.black12,
                ),
                itemBuilder: (context, index) {
                  final prayer = prayerTimes[index];
                  final isHighlighted = index == currentPrayerIndex;
                  
                  return Container(
                    color: isHighlighted 
                        ? const Color(0xFFD4AF7A).withValues(alpha: 0.1)
                        : Colors.white,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      title: Text(
                        prayer.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: isHighlighted 
                              ? const Color(0xFFD4AF7A)
                              : Colors.black87,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            prayer.time,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: isHighlighted 
                                  ? const Color(0xFFD4AF7A)
                                  : Colors.black87,
                            ),
                          ),
                          const SizedBox(width: 16),
                          IconButton(
                            icon: Icon(
                              prayer.hasAlarm 
                                  ? Icons.alarm_on 
                                  : Icons.alarm_off,
                              color: prayer.hasAlarm 
                                  ? const Color(0xFF1E5355)
                                  : Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                prayer.hasAlarm = !prayer.hasAlarm;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}