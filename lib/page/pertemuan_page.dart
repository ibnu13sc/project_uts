import 'package:flutter/material.dart';

class PertemuanPage extends StatelessWidget {
  final String judul;

  const PertemuanPage({super.key, required this.judul});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul), backgroundColor: Colors.blue),
      backgroundColor: const Color(0xFFF3EEF4),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            Center(
              child: Column(
                children: [
                  Text(
                    judul,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Pengenalan Android",
                    style: TextStyle(fontSize: 20, color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            _buildCard(
              "Mempelajari dasar Android Studio, struktur project Flutter, dan cara menjalankan aplikasi pertama.",
            ),

            const SizedBox(height: 30),

            _buildSectionTitle("1. Pengenalan Android"),

            _buildContent(
              "Android adalah sistem operasi berbasis Linux yang bersifat open-source. "
              "Fungsinya adalah untuk mengelola perangkat keras sehingga pengguna dapat menjalankan aplikasi, "
              "mengakses internet, dan melakukan fungsi komunikasi lainnya.",
            ),

            _buildSectionTitle("2. Sejarah Singkat & OHA"),

            _buildBullet(
              "2003: Android Inc. didirikan di Palo Alto, California.",
            ),
            _buildBullet("2005: Google mengakuisisi Android Inc."),
            _buildBullet(
              "2007: Pembentukan Open Handset Alliance (OHA), sebuah kelompok perusahaan teknologi "
              "yang dipimpin Google untuk menciptakan standar terbuka bagi perangkat seluler.",
            ),
            _buildBullet(
              "2008: Perangkat komersial pertama (T-mobile G1/HTC Dream) dirilis.",
            ),

            const SizedBox(height: 30),

            _buildSectionTitle("1. Pengenalan Android"),

            _buildContent(
              "Android adalah sistem operasi berbasis Linux yang bersifat open-source. "
              "Fungsinya adalah untuk mengelola perangkat keras sehingga pengguna dapat menjalankan aplikasi, "
              "mengakses internet, dan melakukan fungsi komunikasi lainnya.",
            ),

            _buildSectionTitle("2. Sejarah Singkat & OHA"),

            _buildBullet(
              "2003: Android Inc. didirikan di Palo Alto, California.",
            ),
            _buildBullet("2005: Google mengakuisisi Android Inc."),
            _buildBullet(
              "2007: Pembentukan Open Handset Alliance (OHA), sebuah kelompok perusahaan teknologi "
              "yang dipimpin Google untuk menciptakan standar terbuka bagi perangkat seluler.",
            ),
            _buildBullet(
              "2008: Perangkat komersial pertama (T-mobile G1/HTC Dream) dirilis.",
            ),

            const SizedBox(height: 20),

            _buildSectionTitle("3. Fitur dan Kategori Aplikasi"),

            _buildContent(
              "Android menawarkan berbagai fitur utama seperti UI yang fleksibel, "
              "akses Google Playstore, multi-tasking, keamanan & privasi, hingga integrasi AI.",
            ),

            const SizedBox(height: 10),

            const Text(
              "Kategori aplikasi Android:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildChip("Sosial Media"),
                _buildChip("Gaming"),
                _buildChip("E-Commerce"),
                _buildChip("Kesehatan"),
                _buildChip("Edukasi"),
              ],
            ),

            const SizedBox(height: 20),

            _buildSectionTitle("4. Arsitektur Android"),

            _buildArchitectureItem(
              "Application",
              "Lapisan yang berhubungan langsung dengan aplikasi pengguna.",
            ),

            _buildArchitectureItem(
              "Application Framework",
              "Lapisan bagi pengembang untuk mengakses hardware dan layanan sistem "
                  "(seperti notifikasi atau alarm).",
            ),

            _buildArchitectureItem(
              "Libraries",
              "Kumpulan fitur yang diakses oleh pengembang untuk menjalankan aplikasi.",
            ),

            _buildArchitectureItem(
              "Android Runtime",
              "Lapisan yang memproses jalannya aplikasi menggunakan implementasi Linux.",
            ),

            _buildArchitectureItem(
              "Linux Kernel",
              "Inti dari sistem operasi Android.",
            ),

            const SizedBox(height: 20),

            _buildSectionTitle("5. Komponen Utama (Core Building Blocks)"),

            _buildComponent(
              "Activity",
              "Dasar untuk layar interaktif/visual yang dilihat pengguna.",
            ),

            _buildComponent(
              "Services",
              "Komponen yang berjalan di latar belakang tanpa antarmuka (UI), "
                  "seperti memutar musik atau mengunduh data.",
            ),

            _buildComponent(
              "Broadcast Receivers",
              "Menangani pesan dari sistem, seperti notifikasi baterai lemah atau status jaringan.",
            ),

            _buildComponent(
              "Content Providers",
              "Mengelola dan berbagi data antar aplikasi secara aman "
                  "(misalnya akses ke kontak atau galeri).",
            ),

            _buildComponent(
              "Intent",
              "Mekanisme komunikasi untuk memerintahkan komponen lain melakukan aksi, "
                  "seperti membuka halaman baru atau kamera.",
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(text, style: const TextStyle(fontSize: 16, height: 1.5)),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildContent(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, height: 1.7),
        textAlign: TextAlign.justify,
      ),
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(fontSize: 18)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16, height: 1.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String text) {
    return Chip(label: Text(text), backgroundColor: Colors.blue.shade100);
  }

  Widget _buildArchitectureItem(String title, String desc) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: const Icon(Icons.layers),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
      ),
    );
  }

  Widget _buildComponent(String title, String desc) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(desc, style: const TextStyle(fontSize: 15, height: 1.6)),
          ],
        ),
      ),
    );
  }
}
