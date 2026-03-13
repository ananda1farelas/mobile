import 'dart:io';

class Mahasiswa {
  String? nama;
  int? nim;
  String? jurusan;

  void tampilkanData() {
    print("Nama    : $nama");
    print("NIM     : $nim");
    print("Jurusan : $jurusan");
  }
}

class MahasiswaAktif extends Mahasiswa {
  int? semester;

  void infoAktif() {
    print("Status  : Mahasiswa Aktif");
    print("Semester: $semester");
  }
}

class MahasiswaAlumni extends Mahasiswa {
  int? tahunLulus;

  void infoAlumni() {
    print("Status      : Mahasiswa Alumni");
    print("Tahun Lulus : $tahunLulus");
  }
}

void main() {
  // isi data dasar dulu
  print("Masukkan nama:");
  String? nama = stdin.readLineSync();

  print("Masukkan NIM:");
  int? nim = int.tryParse(stdin.readLineSync() ?? '');

  print("Masukkan jurusan:");
  String? jurusan = stdin.readLineSync();

  print("Apakah mahasiswa masih aktif? (y/n)");
  String? status = stdin.readLineSync();

  if (status == "y") {
    MahasiswaAktif mhs = MahasiswaAktif();
    mhs.nama = nama;
    mhs.nim = nim;
    mhs.jurusan = jurusan;

    print("Masukkan semester:");
    mhs.semester = int.tryParse(stdin.readLineSync() ?? '');

    print("\n=== DATA MAHASISWA ===");
    mhs.tampilkanData();
    mhs.infoAktif();

  } else {
    MahasiswaAlumni mhs = MahasiswaAlumni();
    mhs.nama = nama;
    mhs.nim = nim;
    mhs.jurusan = jurusan;

    print("Masukkan tahun lulus:");
    mhs.tahunLulus = int.tryParse(stdin.readLineSync() ?? '');

    print("\n=== DATA MAHASISWA ===");
    mhs.tampilkanData();
    mhs.infoAlumni();
  }
}