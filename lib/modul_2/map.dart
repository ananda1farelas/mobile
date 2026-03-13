import 'dart:io';

void main() {
  Map<String, String> data = {
    "nama": "Andi",
    "nim": "123",
  };

  print("Data awal: $data");

  // Tambah data
  data["jurusan"] = "Informatika";
  print("Setelah tambah: $data");

  // Tampilkan berdasarkan key
  print("Nama: ${data["nama"]}");

  // Ubah data
  data["nama"] = "Budi";
  print("Setelah ubah nama: $data");

  // Hapus data
  data.remove("nim");
  print("Setelah hapus nim: $data");

  // Cek key
  print("Apakah ada key jurusan? ${data.containsKey("jurusan")}");

  // Hitung jumlah
  print("Jumlah data: ${data.length}");

  // Tampilkan semua key
  print("Semua key: ${data.keys}");

  // Tampilkan semua value
  print("Semua value: ${data.values}");

  // INPUT single
  stdout.write("Masukkan key baru: ");
  String? key = stdin.readLineSync();
  stdout.write("Masukkan value: ");
  String? value = stdin.readLineSync();
  data[key!] = value!;

  print("Data akhir: $data");
}