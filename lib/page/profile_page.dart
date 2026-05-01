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
              // Header + avatar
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
                  child: Align(
                    alignment: const Alignment(0.0, 2.5),
                    child: const CircleAvatar(
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1725653811863-8ca1776e126a?...',
                      ),
                      radius: 60.0,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 60),
              Text(
                nama ?? "Belum ada nama",
                style: const TextStyle(fontSize: 25, color: Colors.blueGrey),
              ),
              const SizedBox(height: 10),
              Text(
                tempatTinggal ?? "Belum ada tempat tinggal",
                style: const TextStyle(fontSize: 18, color: Colors.black45),
              ),
              const SizedBox(height: 10),
              Text(
                pekerjaan ?? "Belum ada pekerjaan",
                style: const TextStyle(fontSize: 15, color: Colors.black45),
              ),
              const SizedBox(height: 10),
              Text(
                bio ?? "Belum ada bio",
                style: const TextStyle(fontSize: 15, color: Colors.black45),
              ),

              const SizedBox(height: 20),

              // Statistik Card
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Column(
                          children: const [
                            Text(
                              "Project",
                              style: TextStyle(
                                  color: Colors.blueAccent, fontSize: 20),
                            ),
                            SizedBox(height: 7),
                            Text(
                              "16",
                              style: TextStyle(
                                  color: Colors.black, fontSize: 20),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: const [
                            Text(
                              "Followers",
                              style: TextStyle(
                                  color: Colors.blueAccent, fontSize: 20),
                            ),
                            SizedBox(height: 7),
                            Text(
                              "67,000",
                              style: TextStyle(
                                  color: Colors.black, fontSize: 20),
                            ),
                            SizedBox(height: 50),
                          ],
                        ),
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
