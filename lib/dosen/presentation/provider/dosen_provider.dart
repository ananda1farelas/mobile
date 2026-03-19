import 'package:flutter/material.dart';
import '../../data/models/dosen_model.dart';
import '../../data/repositories/dosen_repository.dart';

class DosenProvider extends ChangeNotifier {

  List<DosenModel> dosenList = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> getData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      dosenList = await DosenRepository().getDosenList(); // ✅ nama method benar + await
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}