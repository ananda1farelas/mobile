import 'package:flutter/material.dart';

class DosenWidget extends StatelessWidget {

  final String nama;

  const DosenWidget({super.key, required this.nama});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(nama),
    );
  }

}