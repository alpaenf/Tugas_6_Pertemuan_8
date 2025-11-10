import 'package:flutter/material.dart';

class HasilData extends StatelessWidget {
  final String nama;
  final String nim;
  final String tahunLahir;

  const HasilData({
    Key? key,
    required this.nama,
    required this.nim,
    required this.tahunLahir,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Hitung umur berdasarkan tahun lahir
    int tahunSekarang = DateTime.now().year;
    int umur = tahunSekarang - int.parse(tahunLahir);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Perkenalan"),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Text(
          "Nama saya $nama, NIM $nim, dan umur saya adalah $umur tahun",
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
