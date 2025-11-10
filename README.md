
## Overview

Aplikasi Flutter ini menjelaskan bagaimana data dari form input (ProdukForm) dikirim menuju halaman detail (ProdukDetail) menggunakan Navigator.push dan constructor parameter passing.
Konsep ini digunakan agar data dari halaman form bisa diteruskan ke halaman lain dan ditampilkan kembali.

---

## Struktur File

1. produk_form.dart — Halaman yang berisi form input data produk.
2. produk_detail.dart — Halaman untuk menampilkan detail produk.

---

## Proses Passing Data

### 1. Mengambil Data dari Form

Pada file produk_form.dart digunakan TextEditingController untuk mengambil data dari setiap input field, misalnya:

* final namaProdukController = TextEditingController();
* final jumlahProdukController = TextEditingController();
* final hargaProdukController = TextEditingController();

Controller ini berfungsi untuk menyimpan data sementara dari TextField yang diketik oleh pengguna.

---

### 2. Menghubungkan Controller ke TextField

Setiap TextField harus dihubungkan dengan controller agar data yang dimasukkan pengguna bisa diambil kembali.
Contohnya, TextField untuk nama produk memiliki controller bernama namaProdukController.
Dengan begitu, data dari input pengguna akan tersimpan di namaProdukController.text.

---

### 3. Mengambil Data Saat Tombol Simpan Ditekan

Saat tombol “Simpan” ditekan, semua nilai dari controller akan diambil, kemudian dikirim ke halaman detail menggunakan Navigator.push dan MaterialPageRoute.
Prosesnya seperti berikut:

1. Mengambil data dari setiap controller menggunakan .text.
2. Menggunakan Navigator.push() untuk berpindah halaman.
3. Mengirim data melalui constructor ProdukDetail().

Contohnya, nilai dari namaProdukController, jumlahProdukController, dan hargaProdukController dikirim ke halaman ProdukDetail agar bisa ditampilkan di sana.

---

### 4. Menerima Data di Halaman Detail

Pada file produk_detail.dart data diterima melalui constructor dengan parameter required.
Contohnya, class ProdukDetail memiliki tiga variabel final yaitu kodeProduk, namaProduk, dan hargaProduk.
Nilai dari variabel-variabel ini berasal dari data yang dikirim melalui Navigator.push sebelumnya.

---

### 5. Menampilkan Data di Halaman Detail

Data yang sudah diterima kemudian ditampilkan dalam widget Text menggunakan string interpolation.
Misalnya teks yang ditampilkan:

* Kode Produk : $kodeProduk
* Nama Produk : $namaProduk
* Harga Produk : $hargaProduk

Dengan begitu, pengguna dapat melihat hasil input yang sebelumnya dimasukkan melalui form.

---

## Diagram Alur Data

1. Pengguna mengisi form di halaman ProdukForm.
2. Data tersimpan sementara di TextEditingController.
3. Ketika tombol “Simpan” ditekan, data dikirim menggunakan Navigator.push.
4. Halaman ProdukDetail menerima data melalui constructor.
5. Data ditampilkan di tampilan detail menggunakan widget Text.

---

## Konsep Penting

**TextEditingController**
Digunakan untuk mengontrol dan mengambil nilai dari TextField.

**Navigator.push()**
Digunakan untuk berpindah ke halaman lain sekaligus membawa data yang diperlukan.

**MaterialPageRoute**
Berfungsi sebagai perantara yang menentukan halaman tujuan serta animasi perpindahan halaman.

**Constructor Parameter Passing**
Cara paling sederhana untuk mengirim data antar halaman di Flutter, yaitu dengan menambahkan parameter pada constructor.

**Required Parameter**
Keyword required memastikan bahwa setiap parameter wajib diisi dan tidak bernilai null.

---

