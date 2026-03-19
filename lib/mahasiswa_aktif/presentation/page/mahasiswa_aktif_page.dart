import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/mahasiswa_aktif_provider.dart';
import '../widget/mahasiswa_aktif_widget.dart'; // tambah import ini

class MahasiswaAktifPage extends StatefulWidget {
  const MahasiswaAktifPage({super.key});

  @override
  State<MahasiswaAktifPage> createState() => _MahasiswaAktifPageState();
}

class _MahasiswaAktifPageState extends State<MahasiswaAktifPage> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
      Provider.of<MahasiswaAktifProvider>(context, listen: false).getData()
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MahasiswaAktifProvider>(context);

    return Scaffold(
      body: Builder(
        builder: (_) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.errorMessage != null) {
            return Center(child: Text("Error: ${provider.errorMessage}"));
          }
          return ListView.builder(
            itemCount: provider.mahasiswaAktifList.length,
            itemBuilder: (context, index) {
              final item = provider.mahasiswaAktifList[index];
              return MahasiswaAktifWidget(
                mahasiswaAktif: item,
                index: index, // kirim index untuk nomor urut & warna
              );
            },
          );
        },
      ),
    );
  }
}