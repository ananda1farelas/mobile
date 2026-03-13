import '../models/dosen_model.dart';

class DosenRepository {

  List<DosenModel> getDosen() {
    return [
      DosenModel(nama: "Dr. Andi", nip: "12345"),
      DosenModel(nama: "Dr. Budi", nip: "67890"),
      DosenModel(nama: "Dr. Siti", nip: "54321"),
      DosenModel(nama: "Dr. Rina", nip: "98765"),
    ];
  }

}