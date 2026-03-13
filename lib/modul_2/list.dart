import 'dart:io';

void main() {
  List<String> data = ["Andi", "Budi", "Citra"];

  print("Data awal: $data");

  // Tambah data
  data.add("Dina");
  print("Setelah tambah data: $data");

  // Tampilkan berdasarkan index
  print("Data index 1: ${data[1]}");

  // Ubah data berdasarkan index
  data[1] = "Bambang";
  print("Setelah ubah index 1: $data");

  // Hapus data berdasarkan index
  data.removeAt(0);
  print("Setelah hapus index 0: $data");

  // Hitung jumlah data
  print("Jumlah data: ${data.length}");

  // Looping semua data
  print("Semua data:");
  for (int i = 0; i < data.length; i++) {
    print("Index $i: ${data[i]}");
  }

  // ===== INPUT USER =====
  stdout.write("Masukkan data baru: ");
  String? input = stdin.readLineSync();
  data.add(input!);

  stdout.write("Masukkan index yang ingin ditampilkan: ");
  int indexTampil = int.parse(stdin.readLineSync()!);
  print("Data pada index $indexTampil: ${data[indexTampil]}");

  stdout.write("Masukkan index yang ingin diubah: ");
  int indexUbah = int.parse(stdin.readLineSync()!);
  stdout.write("Masukkan data baru: ");
  String? dataBaru = stdin.readLineSync();
  data[indexUbah] = dataBaru!;
  print("Setelah diubah: $data");

  stdout.write("Masukkan index yang ingin dihapus: ");
  int indexHapus = int.parse(stdin.readLineSync()!);
  data.removeAt(indexHapus);
  print("Data akhir: $data");
}