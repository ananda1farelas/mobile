import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/mahasiswa_provider.dart';
import '../widget/mahasiswa_widget.dart';

class MahasiswaPage extends StatefulWidget {
  const MahasiswaPage({super.key});

  @override
  State<MahasiswaPage> createState() => _MahasiswaPageState();
}

class _MahasiswaPageState extends State<MahasiswaPage> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
      Provider.of<MahasiswaProvider>(context, listen: false).getData()
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MahasiswaProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
      ),
      body: Builder(
        builder: (_) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.errorMessage != null) {
            return Center(child: Text("Error: ${provider.errorMessage}"));
          }
          return ListView.builder(
            itemCount: provider.mahasiswaList.length,
            itemBuilder: (context, index) {
              final mahasiswa = provider.mahasiswaList[index];
              return MahasiswaWidget(mahasiswa: mahasiswa);
            },
          );
        },
      ),
    );
  }
}