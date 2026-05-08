import 'package:flutter/material.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> pertemuan = [
      {
        "title": "Pertemuan 1",
        "subtitle": "Pengenalan",
        "description": "Dasar Android dan Flutter",
      },
      {
        "title": "Pertemuan 2",
        "subtitle": "UI Dasar & Widget",
        "description": "Belajar widget Flutter dan button",
      },
      {
        "title": "Pertemuan 3",
        "subtitle": "Navigasi",
        "description": "Belajar Row, Column, dan Container",
      },
      {
        "title": "Pertemuan 4",
        "subtitle": "Feedback",
        "description": "Belajar Navigator dan Route",
      },
      {
        "title": "Pertemuan 5",
        "subtitle": "Daftar/List",
        "description": "Belajar TextField dan Form",
      },
      {
        "title": "Pertemuan 6",
        "subtitle": "Checkbox",
        "description": "Belajar ListView dan Builder",
      },
      {
        "title": "Pertemuan 7",
        "subtitle": "RadioButton",
        "description": "Dasar integrasi Firebase",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 1-7"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: pertemuan.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.menu_book),
              title: Text(pertemuan[index]['title']!),
              subtitle: Text(pertemuan[index]['subtitle']!),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      title: pertemuan[index]['title']!,
                      subtitle: pertemuan[index]['subtitle']!,
                      description: pertemuan[index]['description']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;

  const DetailPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.blue,
      ),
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
                    title,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            _buildCard(description),

            if (title == "Pertemuan 1") ...[
              const SizedBox(height: 30),
              _buildSectionTitle("1. Pengenalan Android"),
              _buildContent(
                "Android adalah sistem operasi berbasis Linux yang bersifat open-source.",
              ),
              _buildSectionTitle("2. Sejarah Android"),
              _buildBullet("2003: Android Inc didirikan"),
              _buildBullet("2005: Google mengakuisisi Android"),
              _buildBullet("2007: Open Handset Alliance dibentuk"),
              _buildBullet("2008: HTC Dream dirilis"),
            ],

            if (title == "Pertemuan 2") ...[
              const SizedBox(height: 30),

              _buildSectionTitle("1. User Interface (UI)"),

              _buildContent(
                "User Interface adalah tampilan visual dan elemen yang digunakan pengguna untuk berinteraksi dengan aplikasi.",
              ),

              _buildBullet("Input Control"),
              _buildBullet("Navigation"),
              _buildBullet("Informasi"),
              _buildBullet("Kontainer"),

              const SizedBox(height: 20),

              _buildSectionTitle("2. Widget pada Flutter"),

              _buildBullet("Scaffold"),
              _buildBullet("AppBar"),
              _buildBullet("FloatingActionButton"),
              _buildBullet("Drawer"),
              _buildBullet("TextField"),
              _buildBullet("Checkbox"),
              _buildBullet("Card"),
              _buildBullet("Navigator"),

              const SizedBox(height: 20),

              _buildSectionTitle("3. Button Flutter"),

              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Elevated Button ditekan"),
                    ),
                  );
                },
                child: const Text("Elevated Button"),
              ),

              const SizedBox(height: 10),

              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Text Button ditekan"),
                    ),
                  );
                },
                child: const Text("Text Button"),
              ),

              const SizedBox(height: 10),

              OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Outlined Button ditekan"),
                    ),
                  );
                },
                child: const Text("Outlined Button"),
              ),

              const SizedBox(height: 10),

              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Icon Button ditekan"),
                    ),
                  );
                },
                icon: const Icon(Icons.favorite),
              ),
            ],

            
            if (title == "Pertemuan 3") ...[
              const SizedBox(height: 30),

              _buildSectionTitle("1. Scaffold"),

              _buildContent(
                "Scaffold adalah widget utama di Flutter yang berfungsi sebagai kerangka dasar untuk membuat tampilan halaman aplikasi.",
              ),

              _buildBullet("AppBar: Header bagian atas aplikasi."),
              _buildBullet("Body: Konten utama halaman."),
              _buildBullet("FloatingActionButton (FAB): Tombol aksi utama."),
              _buildBullet("Drawer: Menu navigasi samping."),
              _buildBullet("BottomNavigationBar: Navigasi bagian bawah aplikasi."),
              _buildBullet("SnackBar & BottomSheet: Pesan singkat dan panel bawah."),

              const SizedBox(height: 20),

              _buildSectionTitle("2. Navigator"),

              _buildContent(
                "Navigator digunakan untuk mengatur perpindahan halaman dalam aplikasi Flutter.",
              ),

              _buildBullet("Navigator.push(): Membuka halaman baru."),
              _buildBullet("Navigator.pop(): Kembali ke halaman sebelumnya."),

              const SizedBox(height: 20),

              _buildSectionTitle("3. Simulasi Navigator"),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Scaffold(
                        appBar: AppBar(
                          title: const Text("Halaman Baru"),
                          backgroundColor: Colors.blue,
                        ),
                        body: const Center(
                          child: Text(
                            "Ini halaman hasil Navigator.push()",
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                  );
                },
                child: const Text("Buka Halaman Baru"),
              ),

              const SizedBox(height: 20),

              _buildSectionTitle("4. Latihan Praktis"),

              _buildContent(
                "Materi mencakup latihan instalasi package melalui terminal dan implementasi Scaffold serta Navigator pada aplikasi Flutter.",
              ),
            ],


            
            if (title == "Pertemuan 4") ...[
              const SizedBox(height: 30),

              _buildSectionTitle("1. Toast pada Flutter"),

              _buildContent(
                "Toast adalah pesan notifikasi kecil yang muncul sementara di layar untuk memberikan informasi singkat kepada pengguna.",
              ),

              _buildBullet("Fungsi utama: memberikan feedback cepat."),
              _buildBullet("Menggunakan package fluttertoast."),
              _buildBullet("Parameter: msg, toastLength, gravity, backgroundColor."),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Ini simulasi Toast Flutter"),
                    ),
                  );
                },
                child: const Text("Tampilkan Toast"),
              ),

              const SizedBox(height: 30),

              _buildSectionTitle("2. Alert Dialog pada Flutter"),

              _buildContent(
                "AlertDialog digunakan untuk menampilkan popup yang memerlukan perhatian pengguna.",
              ),

              _buildBullet("title: Judul dialog"),
              _buildBullet("content: Isi pesan"),
              _buildBullet("actions: Tombol aksi"),
              _buildBullet("shape: Bentuk dialog"),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Alert Dialog"),
                      content: const Text(
                        "Ini contoh Alert Dialog pada Flutter.",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text("Tampilkan Alert"),
              ),

              const SizedBox(height: 30),

              _buildSectionTitle("3. Latihan Praktis & Struktur Proyek"),

              _buildContent(
                "Materi mencakup instalasi package fluttertoast, manajemen folder proyek, serta implementasi navigasi halaman dan penggunaan Toast serta Alert Dialog.",
              ),
            ],


            
            if (title == "Pertemuan 5") ...[
              const SizedBox(height: 30),

              _buildSectionTitle("1. Pengenalan ListView"),

              _buildContent(
                "ListView adalah widget di Flutter yang digunakan untuk menampilkan daftar item secara scrollable baik vertikal maupun horizontal.",
              ),

              _buildBullet("Digunakan untuk daftar kontak, katalog produk, dan data dinamis."),

              const SizedBox(height: 20),

              _buildSectionTitle("2. Jenis-Jenis ListView"),

              _buildBullet("ListView Default"),
              _buildBullet("ListView.builder"),
              _buildBullet("ListView.separated"),
              _buildBullet("ListView.horizontal"),

              const SizedBox(height: 20),

              _buildSectionTitle("3. Implementasi Teknikal"),

              _buildContent(
                "Materi mencakup konfigurasi proyek, manajemen struktur file, dan implementasi widget ListView pada Flutter.",
              ),

              const SizedBox(height: 20),

              _buildSectionTitle("4. Komponen Pendukung"),

              _buildContent(
                "Widget seperti ListTile digunakan untuk menampilkan ikon, judul, dan subjudul dalam satu baris daftar.",
              ),

              const SizedBox(height: 20),

              _buildSectionTitle("5. Contoh ListView Sederhana"),

              SizedBox(
                height: 250,
                child: ListView(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.person),
                      title: Text("Ragil Nur Iman"),
                      subtitle: Text("Mobile Programming"),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.phone_android),
                      title: Text("Flutter"),
                      subtitle: Text("ListView Widget"),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.code),
                      title: Text("Dart"),
                      subtitle: Text("Programming Language"),
                    ),
                  ],
                ),
              ),
            ],


            
            if (title == "Pertemuan 6") ...[
              const SizedBox(height: 30),

              _buildSectionTitle("1. Pengenalan CheckBox"),

              _buildContent(
                "CheckBox adalah widget input pada Flutter yang digunakan untuk memilih opsi boolean (true/false).",
              ),

              _buildBullet("Digunakan pada formulir, pengaturan aplikasi, dan daftar tugas."),

              const SizedBox(height: 20),

              _buildSectionTitle("2. Properti dan Method Utama"),

              _buildBullet("onChanged: Dipanggil saat Checkbox diklik."),
              _buildBullet("setState(): Memperbarui tampilan UI."),
              _buildBullet("fillColor: Mengatur warna Checkbox."),
              _buildBullet("tristate: Mengaktifkan tiga status Checkbox."),

              const SizedBox(height: 20),

              _buildSectionTitle("3. Jenis-Jenis CheckBox"),

              _buildBullet("CheckBox Dasar"),
              _buildBullet("CheckboxListTile"),
              _buildBullet("Tri-State Checkbox"),

              const SizedBox(height: 20),

              _buildSectionTitle("4. Contoh CheckBox"),

              const StatefulCheckbox(),

              const SizedBox(height: 20),

              _buildSectionTitle("5. Latihan Praktis dan Struktur Proyek"),

              _buildContent(
                "Mahasiswa mempraktikkan penggunaan CheckBox dengan struktur folder page dan pertemuan serta implementasi pada main.dart.",
              ),
            ],


            
            if (title == "Pertemuan 7") ...[
              const SizedBox(height: 30),

              _buildSectionTitle("1. Pengenalan RadioButton"),

              _buildContent(
                "RadioButton adalah komponen UI yang memungkinkan pengguna memilih satu opsi dari beberapa pilihan.",
              ),

              _buildBullet("Digunakan untuk formulir pilihan tunggal."),
              _buildBullet("Digunakan pada pengaturan preferensi pengguna."),
              _buildBullet("Digunakan pada kuis atau filter data."),

              const SizedBox(height: 20),

              _buildSectionTitle("2. Properti Utama RadioButton"),

              _buildBullet("value"),
              _buildBullet("groupValue"),
              _buildBullet("onChanged"),
              _buildBullet("activeColor"),
              _buildBullet("toggleable"),

              const SizedBox(height: 20),

              _buildSectionTitle("3. Jenis-Jenis RadioButton"),

              _buildBullet("RadioListTile"),
              _buildBullet("Radio Horizontal"),
              _buildBullet("Radio Toggleable"),

              const SizedBox(height: 20),

              _buildSectionTitle("4. Contoh Radio Button"),

              const StatefulRadioExample(),

              const SizedBox(height: 20),

              _buildSectionTitle("5. Latihan Praktis & Struktur Proyek"),

              _buildContent(
                "Mahasiswa mempraktikkan penggunaan RadioButton dengan mengelola state pilihan secara dinamis.",
              ),
            ],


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
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildContent(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, height: 1.6),
      ),
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• "),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}


class StatefulCheckbox extends StatefulWidget {
  const StatefulCheckbox({super.key});

  @override
  State<StatefulCheckbox> createState() => _StatefulCheckboxState();
}

class _StatefulCheckboxState extends State<StatefulCheckbox> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Checkbox(
          value: isChecked,
          onChanged: (value) {
            setState(() {
              isChecked = value!;
            });
          },
        ),

        Text(
          isChecked
              ? "Checkbox Dicentang"
              : "Checkbox Belum Dicentang",
        ),

        const SizedBox(height: 20),

        CheckboxListTile(
          value: isChecked,
          title: const Text("CheckboxListTile"),
          subtitle: const Text("Contoh Checkbox Flutter"),
          secondary: const Icon(Icons.check_box),
          onChanged: (value) {
            setState(() {
              isChecked = value!;
            });
          },
        ),
      ],
    );
  }
}


class StatefulRadioExample extends StatefulWidget {
  const StatefulRadioExample({super.key});

  @override
  State<StatefulRadioExample> createState() => _StatefulRadioExampleState();
}

class _StatefulRadioExampleState extends State<StatefulRadioExample> {
  String? selectedValue = "Flutter";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        RadioListTile<String>(
          title: const Text("Flutter"),
          value: "Flutter",
          groupValue: selectedValue,
          onChanged: (value) {
            setState(() {
              selectedValue = value;
            });
          },
        ),

        RadioListTile<String>(
          title: const Text("Dart"),
          value: "Dart",
          groupValue: selectedValue,
          onChanged: (value) {
            setState(() {
              selectedValue = value;
            });
          },
        ),

        RadioListTile<String>(
          title: const Text("Firebase"),
          value: "Firebase",
          groupValue: selectedValue,
          onChanged: (value) {
            setState(() {
              selectedValue = value;
            });
          },
        ),

        const SizedBox(height: 20),

        Text(
          "Pilihan: ${selectedValue ?? '-'}",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
