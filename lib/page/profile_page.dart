import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String? nama;
  final String? tempatTinggal;
  final String? pekerjaan;
  final String? bio;

  const ProfilePage({
    super.key,
    this.nama,
    this.tempatTinggal,
    this.pekerjaan,
    this.bio,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header + avatar tetap sama
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1504805572947-34fad45aed93?...',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 200,
                  child: const Align(
                    alignment: Alignment(0.0, 2.5),
                    child: CircleAvatar(
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1725653811863-8ca1776e126a?...',
                      ),
                      radius: 60.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 60),

              // Nama, pekerjaan, lalu tombol detail di bawahnya
              Text(
                nama ?? "Belum ada nama",
                style: const TextStyle(fontSize: 25, color: Colors.blueGrey),
              ),
              const SizedBox(height: 10),
              Text(
                pekerjaan ?? "Belum ada pekerjaan",
                style: const TextStyle(fontSize: 15, color: Colors.black45),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Detail Profil"),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Nama: ${nama ?? '-'}"),
                            Text("Tempat Tinggal: ${tempatTinggal ?? '-'}"),
                            Text("Pekerjaan: ${pekerjaan ?? '-'}"),
                            Text("Bio: ${bio ?? '-'}"),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Tutup"),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: const Text("Detail selengkapnya"),
              ),

              const SizedBox(height: 20),

              // Statistik card tetap sama
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      Column(
                        children: [
                          Text("Projects",
                              style: TextStyle(
                                  color: Colors.blueGrey, fontSize: 22.0)),
                          SizedBox(height: 7),
                          Text("15",
                              style: TextStyle(
                                  color: Colors.black45, fontSize: 20.0)),
                        ],
                      ),
                      Column(
                        children: [
                          Text("Followers",
                              style: TextStyle(
                                  color: Colors.blueGrey, fontSize: 22.0)),
                          SizedBox(height: 7),
                          Text("2000",
                              style: TextStyle(
                                  color: Colors.black45, fontSize: 20.0)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
