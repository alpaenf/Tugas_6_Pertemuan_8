import 'package:flutter/material.dart';
import 'package:praktikum_flutter/ui/hasil_data.dart';

class NimTugas extends StatefulWidget {
  const NimTugas({Key? key}) : super(key: key);

  @override
  _NimTugasState createState() => _NimTugasState();
}

class _NimTugasState extends State<NimTugas> {
  final namaController = TextEditingController();
  final nimController = TextEditingController();
  final tahunLahirController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Input Data"),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _textNama(),
            const SizedBox(height: 20),
            _textNIM(),
            const SizedBox(height: 20),
            _textTahunLahir(),
            const SizedBox(height: 30),
            Center(child: _tombolSimpan()),
          ],
        ),
      ),
    );
  }

  // Input Nama
  Widget _textNama() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Nama",
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          ),
          controller: namaController,
        ),
      ],
    );
  }

  // Input NIM
  Widget _textNIM() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "NIM",
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          ),
          controller: nimController,
        ),
      ],
    );
  }

  // Input Tahun Lahir
  Widget _textTahunLahir() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Tahun Lahir",
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          ),
          controller: tahunLahirController,
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }

  // Tombol Simpan
  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        String nama = namaController.text;
        String nim = nimController.text;
        String tahunLahir = tahunLahirController.text;

        // Validasi input
        if (nama.isEmpty || nim.isEmpty || tahunLahir.isEmpty) {
          // Tampilkan pesan error jika ada field yang kosong
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Semua field harus diisi!"),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        // Navigate ke halaman hasil
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => HasilData(
              nama: nama,
              nim: nim,
              tahunLahir: tahunLahir,
            ),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
      ),
      child: const Text(
        "Simpan",
        style: TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    nimController.dispose();
    tahunLahirController.dispose();
    super.dispose();
  }
}
