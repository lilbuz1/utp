import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool showArabicVerseNumber = true;
  bool showLatinTransliteration = true;
  bool showIndonesianTranslation = true;
  bool enableWordByWord = false;
  bool keepScreenOn = true;
  bool showFullScreen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E5355),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Pengaturan',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
      body: ListView(
        children: [
          _buildSection('Arabic'),
          _buildSettingTile(
            title: 'Jenis Penulisan Arabic',
            subtitle: 'IndoPak (Asia)',
            trailing: null,
          ),
          _buildSettingTile(
            title: 'Ukuran Font Arabic',
            subtitle: '18 px',
            trailing: null,
          ),
          const Divider(height: 1),
          
          _buildSection('Tajwid Berwarna'),
          _buildSwitchTile(
            title: 'Tajwid Berwarna',
            subtitle: 'Mengaktifkan dan nonaktifkan tajwid berwarna serta penjelasannya',
            value: true,
            onChanged: (val) {},
          ),
          const Divider(height: 1),
          
          _buildSection('Nomor Ayat Arabic'),
          _buildSwitchTile(
            title: 'Nomor Ayat Arabic',
            subtitle: 'Perlihatkan nomor ayat arabic di ayat',
            value: showArabicVerseNumber,
            onChanged: (val) {
              setState(() => showArabicVerseNumber = val);
            },
          ),
          const Divider(height: 1),
          
          _buildSection('Latin (Transliterasi)'),
          _buildSwitchTile(
            title: 'Aktifkan Latin',
            subtitle: 'Perlihatkan latin (transliterasi) Qur\'an',
            value: showLatinTransliteration,
            onChanged: (val) {
              setState(() => showLatinTransliteration = val);
            },
          ),
          _buildSettingTile(
            title: 'Ukuran Font Latin',
            subtitle: '16 px',
            trailing: null,
          ),
          const Divider(height: 1),
          
          _buildSection('Terjemahan'),
          _buildSwitchTile(
            title: 'Aktifkan Terjemahan',
            subtitle: 'Perlihatkan terjemahan Qur\'an Bahasa Indonesia',
            value: showIndonesianTranslation,
            onChanged: (val) {
              setState(() => showIndonesianTranslation = val);
            },
          ),
          _buildSettingTile(
            title: 'Penerjemah',
            subtitle: 'Kemenag-RI',
            trailing: null,
          ),
          _buildSettingTile(
            title: 'Ukuran Font Terjemahan',
            subtitle: '16 px',
            trailing: null,
          ),
          _buildSwitchTile(
            title: 'Kata Demi Kata',
            subtitle: 'Aktifkan terjemahan Al-Qur\'an perkala (llfur ad kaem wal beta)',
            value: enableWordByWord,
            onChanged: (val) {
              setState(() => enableWordByWord = val);
            },
          ),
          const Divider(height: 1),
          
          _buildSection('Audio Muratal'),
          _buildSettingTile(
            title: 'Qori Muratal',
            subtitle: 'Mishari Rashid',
            trailing: null,
          ),
          _buildSettingTile(
            title: 'Audio Manager',
            subtitle: 'Unduh dan hapus multi select audio muratal',
            trailing: null,
          ),
          const Divider(height: 1),
          
          _buildSection('Umum'),
          _buildSettingTile(
            title: 'Tema Aplikasi',
            subtitle: 'Mengikuti Perangkat',
            trailing: null,
          ),
          _buildSettingTile(
            title: 'Aksi Popup Ayat',
            subtitle: 'Diklik',
            trailing: null,
          ),
          _buildSwitchTile(
            title: 'Biarkan Layar Menyala',
            subtitle: 'Biarkan layar tetap menyala ketika membaca Al-Qur\'an',
            value: keepScreenOn,
            onChanged: (val) {
              setState(() => keepScreenOn = val);
            },
          ),
          _buildSwitchTile(
            title: 'Layar Penuh',
            subtitle: 'Aktifkan layar penuh (tanpa notifbar)',
            value: showFullScreen,
            onChanged: (val) {
              setState(() => showFullScreen = val);
            },
          ),
          const Divider(height: 1),
          
          _buildSection('Lainnya'),
          _buildSettingTile(
            title: 'Premium',
            subtitle: 'Membuat pengalaman lebih baik',
            trailing: const Icon(Icons.card_giftcard, color: Colors.green),
          ),
          _buildSettingTile(
            title: 'Beri Rating',
            subtitle: 'Berikan rating aplikasi ini di Play Store',
            trailing: const Icon(Icons.star, color: Colors.amber),
          ),
          _buildSettingTile(
            title: 'Informasi & Privasi',
            subtitle: 'Informasi dan kebijakan privasi aplikasi',
            trailing: const Icon(Icons.info_outline, color: Colors.blue),
          ),
          const SizedBox(height: 60),
          
          // Contact Icons at bottom
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildContactIcon(Icons.chat_bubble_outline, Colors.green),
                const SizedBox(width: 20),
                _buildContactIcon(Icons.email_outlined, Colors.red),
                const SizedBox(width: 20),
                _buildContactIcon(Icons.language, Colors.blue),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: TextButton(
              onPressed: () {},
              child: const Text(
                'Kontak Kami',
                style: TextStyle(
                  color: Color(0xFF1E5355),
                  fontSize: 14,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSection(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      color: const Color(0xFFE8E8E0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Colors.black54,
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required String title,
    required String subtitle,
    Widget? trailing,
  }) {
    return Container(
      color: Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.black54,
          ),
        ),
        trailing: trailing,
        onTap: () {},
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      color: Colors.white,
      child: SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.black54,
          ),
        ),
        value: value,
        onChanged: onChanged,
        activeThumbColor: const Color(0xFF1E5355),
      ),
    );
  }

  Widget _buildContactIcon(IconData icon, Color color) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }
}