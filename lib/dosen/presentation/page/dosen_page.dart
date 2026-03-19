import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/dosen_provider.dart';
import '../widget/dosen_widget.dart';

class DosenPage extends StatefulWidget {
  const DosenPage({super.key});

  @override
  State<DosenPage> createState() => _DosenPageState();
}

class _DosenPageState extends State<DosenPage> {
  
  @override
  void initState() {
    super.initState();
    // Panggil getData() saat halaman pertama kali dibuka
    Future.microtask(() =>
      Provider.of<DosenProvider>(context, listen: false).getData()
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DosenProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Dosen"),
      ),
      body: Builder(
        builder: (_) {
          // Tampilkan loading
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          // Tampilkan error
          if (provider.errorMessage != null) {
            return Center(child: Text("Error: ${provider.errorMessage}"));
          }
          // Tampilkan list
          return ListView.builder(
            itemCount: provider.dosenList.length,
            itemBuilder: (context, index) {
              final dosen = provider.dosenList[index];
              return DosenWidget(dosen: dosen);
            },
          );
        },
      ),
    );
  }
}