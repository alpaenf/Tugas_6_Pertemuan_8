import 'package:flutter/material.dart';
import 'package:praktikum_flutter/ui/produk_detail.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({Key? key}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final namaProdukController = TextEditingController();
  final jumlahProdukController = TextEditingController();
  final hargaProdukController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Produk"),
      ),
      body: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _textNamaProduk(),
            _textJumlahProduk(),
            _textHargaProduk(),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }

  // Input Nama Produk
  Widget _textNamaProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Nama Produk"),
      controller: namaProdukController,
    );
  }

  // Input Jumlah Produk
  Widget _textJumlahProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Jumlah"),
      controller: jumlahProdukController,
    );
  }

  // Input Harga Produk
  Widget _textHargaProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Harga"),
      controller: hargaProdukController,
    );
  }

  // Tombol Simpan
  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        String nama = namaProdukController.text;
        String jumlah = jumlahProdukController.text;
        String harga = hargaProdukController.text;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: jumlah,
              namaProduk: nama,
              hargaProduk: harga,
            ),
          ),
        );
      },
      child: const Text("Simpan"),
    );
  }
}
