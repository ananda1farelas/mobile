import 'dart:io';

void main() {
  Set<String> data = {"Andi", "Budi", "Citra"};

  print("Data awal: $data");

  // Tambah data
  data.add("Dina");
  print("Setelah tambah: $data");

  // Tambah duplicate
  data.add("Dina");
  print("Setelah tambah duplicate: $data");

  // Hapus data
  data.remove("Budi");
  print("Setelah hapus Budi: $data");

  // Cek data tertentu
  print("Apakah ada Andi? ${data.contains("Andi")}");

  // Hitung jumlah data
  print("Jumlah data: ${data.length}");

  // INPUT
  stdout.write("Masukkan data baru: ");
  String? input = stdin.readLineSync();
  data.add(input!);
  print("Data akhir: $data");
}