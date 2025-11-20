import 'package:flutter/material.dart';
import '../data/quran_data.dart';

class JuzListScreen extends StatelessWidget {
  const JuzListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final juzList = QuranData.getJuzList();

    return Container(
      color: const Color(0xFFF5F5F0),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: juzList.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, color: Colors.black12),
        itemBuilder: (context, index) {
          final juz = juzList[index];
          return Container(
            color: Colors.white,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFD4AF7A), width: 2),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${juz.number}',
                    style: const TextStyle(
                      color: Color(0xFF1E5355),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              title: Text(
                'Juz ${juz.number}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              subtitle: Text(
                'Mulai di: ${juz.startSurah} ayat ${juz.startAyah}',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFFD4AF7A),
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Membuka Juz ${juz.number}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
