import 'package:flutter/material.dart';

class LamaranPage extends StatelessWidget {
  const LamaranPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data Dummy Lamaran
    final lamaranList = [
      {
        'posisi': 'Staff IT',
        'perusahaan': 'PT Maju Jaya',
        'status': 'Diproses',
        'tanggal': '12-11-2025 08:30',
      },
      {
        'posisi': 'Admin Gudang',
        'perusahaan': 'CV Sumber Rejeki',
        'status': 'Diterima',
        'tanggal': '15-11-2025 09:00',
      },
      {
        'posisi': 'Marketing Executive',
        'perusahaan': 'PT Sentosa Abadi',
        'status': 'Ditolak',
        'tanggal': '18-11-2025 10:15',
      },
      {
        'posisi': 'Accounting Staff',
        'perusahaan': 'CV Berkah Makmur',
        'status': 'Diproses',
        'tanggal': '20-11-2025 14:20',
      },
      {
        'posisi': 'Customer Service',
        'perusahaan': 'PT Digital Prima',
        'status': 'Menunggu',
        'tanggal': '22-11-2025 11:00',
      },
      {
        'posisi': 'Web Developer',
        'perusahaan': 'PT Tech Solution',
        'status': 'Diterima',
        'tanggal': '25-11-2025 13:45',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Lamaran'), centerTitle: true),
      body: lamaranList.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.assignment_outlined, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Belum ada lamaran',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: lamaranList.length,
              itemBuilder: (context, index) {
                final lamaran = lamaranList[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Posisi yang Dilamar
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                lamaran['posisi']!,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1976D2),
                                ),
                              ),
                            ),
                            // Status Badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: _getStatusColor(lamaran['status']!),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                lamaran['status']!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Nama Perusahaan
                        Row(
                          children: [
                            const Icon(
                              Icons.business,
                              size: 18,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                lamaran['perusahaan']!,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Tanggal dan Waktu Lamaran
                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_today,
                              size: 18,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              lamaran['tanggal']!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'diterima':
        return Colors.green;
      case 'ditolak':
        return Colors.red;
      case 'diproses':
        return Colors.orange;
      case 'menunggu':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }
}
