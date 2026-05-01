import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final Function(String, String, String, String) onSubmit;
  final VoidCallback onDelete;

  const BerandaPage({super.key, required this.onSubmit, required this.onDelete});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final _namaController = TextEditingController();
  final _tempatController = TextEditingController();
  final _pekerjaanController = TextEditingController();
  final _bioController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Pertemuan 4"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Input form
            TextField(controller: _namaController, decoration: const InputDecoration(labelText: "Nama")),
            TextField(controller: _tempatController, decoration: const InputDecoration(labelText: "Tempat Tinggal")),
            TextField(controller: _pekerjaanController, decoration: const InputDecoration(labelText: "Pekerjaan")),
            TextField(controller: _bioController, decoration: const InputDecoration(labelText: "Bio")),
            const SizedBox(height: 20),

            // Submit
            const SizedBox(height: 10),
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath:AnimatedImage.confirm,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText("Apakah kamu ingin menambahkan data"),
                  onConfirmButtonPressed: (ctx) {
                    widget.onSubmit(
                      _namaController.text,
                      _tempatController.text,
                      _pekerjaanController.text,
                      _bioController.text,
                    );
                    CherryToast.success(
                      inheritThemeColors: true,
                      title: const Text("Berhasil menambahkan data!"),
                      borderRadius: 0,
                    ).show(context);
                    Navigator.pop(context);
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Submit",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),


            // Delete
            const SizedBox(height: 10),
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath: AnimatedImage.warning,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText("Apakah kamu ingin menghapus data"),
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      inheritThemeColors: true,
                      title: const Text("Berhasil menghapus data!"),
                      borderRadius: 0,
                    ).show(context);
                    widget.onDelete();
                    Navigator.pop(context);
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Delete",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),


            // Show Dialog
            const SizedBox(height: 10),
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("AlertDialog"),
                    content: const Text("Ini AlertDialog"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text("Tutup"),
                      ),
                    ],
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Show Dialog",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
