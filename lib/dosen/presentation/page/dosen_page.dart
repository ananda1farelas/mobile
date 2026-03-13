import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/dosen_provider.dart';

class DosenPage extends StatelessWidget {
  const DosenPage({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<DosenProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Dosen"),
      ),

      body: ListView.builder(
        itemCount: provider.dosenList.length,
        itemBuilder: (context, index) {

          final dosen = provider.dosenList[index];

          return ListTile(
            title: Text(dosen.nama),
            subtitle: Text("NIP: ${dosen.nip}"),
          );
        },
      ),
    );
  }
}