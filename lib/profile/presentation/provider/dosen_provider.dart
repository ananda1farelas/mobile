import 'package:flutter/material.dart';
import '../../data/models/dosen_model.dart';
import '../../data/repositories/dosen_repository.dart';

class DosenProvider extends ChangeNotifier {

  List<DosenModel> dosenList = [];

  void getData() {
    dosenList = DosenRepository().getDosen();
    notifyListeners();
  }

}