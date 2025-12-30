import 'package:flutter/material.dart';

class LowonganPage extends StatelessWidget {
  const LowonganPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data Dummy Lowongan
    final lowonganList = [
      {
        'posisi': 'Staff IT',
        'perusahaan': 'PT Maju Jaya',
        'lokasi': 'Soreang',
        'tipe': 'Full-time',
      },
      {
        'posisi': 'Admin Gudang',
        'perusahaan': 'CV Sumber Rejeki',
        'lokasi': 'Cileunyi',
        'tipe': 'Kontrak',
      },
      {
        'posisi': 'Marketing Executive',
        'perusahaan': 'PT Sentosa Abadi',
        'lokasi': 'Baleendah',
        'tipe': 'Full-time',
      },
      {
        'posisi': 'Accounting Staff',
        'perusahaan': 'CV Berkah Makmur',
        'lokasi': 'Majalaya',
        'tipe': 'Full-time',
      },
      {
        'posisi': 'Customer Service',
        'perusahaan': 'PT Digital Prima',
        'lokasi': 'Cicalengka',
        'tipe': 'Part-time',
      },
      {
        'posisi': 'Graphic Designer',
        'perusahaan': 'CV Kreasi Media',
        'lokasi': 'Rancaekek',
        'tipe': 'Freelance',
      },
      {
        'posisi': 'HR Manager',
        'perusahaan': 'PT Mandiri Sejahtera',
        'lokasi': 'Dayeuhkolot',
        'tipe': 'Full-time',
      },
      {
        'posisi': 'Web Developer',
        'perusahaan': 'PT Tech Solution',
        'lokasi': 'Katapang',
        'tipe': 'Kontrak',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Lowongan Pekerjaan'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: lowonganList.length,
        itemBuilder: (context, index) {
          final lowongan = lowonganList[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Posisi (Bold & Besar)
                  Text(
                    lowongan['posisi']!,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Perusahaan
                  Row(
                    children: [
                      const Icon(Icons.business, size: 18, color: Colors.grey),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          lowongan['perusahaan']!,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Lokasi
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 18,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        lowongan['lokasi']!,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Tipe Pekerjaan
                  Row(
                    children: [
                      const Icon(
                        Icons.work_outline,
                        size: 18,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getTipeColor(lowongan['tipe']!),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          lowongan['tipe']!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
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

  Color _getTipeColor(String tipe) {
    switch (tipe.toLowerCase()) {
      case 'full-time':
        return Colors.green;
      case 'part-time':
        return Colors.orange;
      case 'kontrak':
        return Colors.blue;
      case 'freelance':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}
