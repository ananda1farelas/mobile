import 'package:flutter/material.dart';
import '../../data/models/mahasiswa_aktif_model.dart';
import '../../data/repositories/mahasiswa_aktif_repository.dart';

class MahasiswaAktifProvider extends ChangeNotifier {

  List<MahasiswaAktifModel> mahasiswaAktifList = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> getData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Ganti ke getMahasiswaAktifHttp() kalau mau pakai versi HTTP
      mahasiswaAktifList = await MahasiswaAktifRepository().getMahasiswaAktifDio();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}