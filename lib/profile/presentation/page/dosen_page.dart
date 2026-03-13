import 'package:flutter/material.dart';

class DosenPage extends StatelessWidget {

  const DosenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Dosen"),
      ),
      body: const Center(
        child: Text("Halaman Dosen"),
      ),
    );
  }

}