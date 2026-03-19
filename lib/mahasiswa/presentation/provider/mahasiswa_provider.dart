import 'package:flutter/material.dart';
import '../../data/models/mahasiswa_model.dart';
import '../../data/repositories/mahasiswa_repository.dart';

class MahasiswaProvider extends ChangeNotifier {

  List<MahasiswaModel> mahasiswaList = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> getData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Ganti ke getMahasiswaListHttp() kalau mau pakai versi HTTP
      mahasiswaList = await MahasiswaRepository().getMahasiswaListDio();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}