import '../models/dosen_model.dart';

class DosenRepository {

  List<DosenModel> getDosen() {

    return [
      DosenModel(nama: "Dr. Andi", nip: "123"),
      DosenModel(nama: "Dr. Budi", nip: "456"),
      DosenModel(nama: "Dr. Siti", nip: "789"),
    ];

  }

}