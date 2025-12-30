import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifikasiLowongan = true;
  bool _modeGelap = false;
  bool _notifikasiStatusLamaran = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 10),

          // Header Notifikasi
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Text(
              'Notifikasi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
          ),

          // Notifikasi Lowongan Baru
          Card(
            child: SwitchListTile(
              secondary: const Icon(
                Icons.notifications_active,
                color: Color(0xFF1976D2),
              ),
              title: const Text(
                'Notifikasi Lowongan Baru',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              subtitle: const Text(
                'Dapatkan notifikasi untuk lowongan baru',
                style: TextStyle(fontSize: 13),
              ),
              value: _notifikasiLowongan,
              activeColor: const Color(0xFF1976D2),
              onChanged: (bool value) {
                setState(() {
                  _notifikasiLowongan = value;
                });
              },
            ),
          ),

          const SizedBox(height: 12),

          // Notifikasi Status Lamaran
          Card(
            child: SwitchListTile(
              secondary: const Icon(
                Icons.assignment_turned_in,
                color: Color(0xFF1976D2),
              ),
              title: const Text(
                'Notifikasi Status Lamaran',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              subtitle: const Text(
                'Dapatkan notifikasi perubahan status lamaran',
                style: TextStyle(fontSize: 13),
              ),
              value: _notifikasiStatusLamaran,
              activeColor: const Color(0xFF1976D2),
              onChanged: (bool value) {
                setState(() {
                  _notifikasiStatusLamaran = value;
                });
              },
            ),
          ),

          const SizedBox(height: 30),

          // Header Tampilan
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Text(
              'Tampilan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
          ),

          // Mode Gelap
          Card(
            child: SwitchListTile(
              secondary: Icon(
                _modeGelap ? Icons.dark_mode : Icons.light_mode,
                color: const Color(0xFF1976D2),
              ),
              title: const Text(
                'Mode Gelap',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                _modeGelap ? 'Mode gelap aktif' : 'Mode terang aktif',
                style: const TextStyle(fontSize: 13),
              ),
              value: _modeGelap,
              activeColor: const Color(0xFF1976D2),
              onChanged: (bool value) {
                setState(() {
                  _modeGelap = value;
                });
                // TODO: Implementasi mode gelap
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      value
                          ? 'Mode gelap diaktifkan'
                          : 'Mode terang diaktifkan',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 30),

          // Informasi Aplikasi
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Icon(
                    Icons.info_outline,
                    size: 48,
                    color: Color(0xFF1976D2),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'SmartJob Mobile',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Versi 1.0.0',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Dinas Tenaga Kerja Kabupaten Bandung',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
