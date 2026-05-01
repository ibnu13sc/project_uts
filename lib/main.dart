import 'package:flutter/material.dart';
import 'package:project1/page/beranda_page.dart';
import 'package:project1/page/profile_page.dart';
import 'package:project1/page/list_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentPage = 0;

  // Data untuk ProfilePage
  String? nama;
  String? tempatTinggal;
  String? pekerjaan;
  String? bio;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      BerandaPage(
        onSubmit: (n, t, p, b) {
          setState(() {
            nama = n;
            tempatTinggal = t;
            pekerjaan = p;
            bio = b;
          });
        },
        onDelete: () {
          setState(() {
            nama = null;
            tempatTinggal = null;
            pekerjaan = null;
            bio = null;
          });
        },
      ),
      ProfilePage(
        nama: nama,
        tempatTinggal: tempatTinggal,
        pekerjaan: pekerjaan,
        bio: bio,
      ),
      const ListPage(),
      
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        body: pages[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.list),
              title: Text("List"),
              selectedColor: Colors.blue
            ),
          ],
        ),
      ),
    );
  }
}
