import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' as riverpod;

import 'providers/dashboard_provider.dart';
import 'pages/dashboard_provider_page.dart';

// Dosen (Riverpod)
import 'dosen/presentation/page/dosen_page.dart';

// Mahasiswa (Riverpod)
import 'mahasiswa/presentation/page/mahasiswa_page.dart';

// Mahasiswa Aktif (Provider biasa)
import 'mahasiswa_aktif/presentation/page/mahasiswa_aktif_page.dart';
import 'mahasiswa_aktif/presentation/provider/mahasiswa_aktif_provider.dart';

void main() {
  runApp(
    riverpod.ProviderScope(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => DashboardProvider(),
          ),
          ChangeNotifierProvider(
            create: (_) => MahasiswaAktifProvider()..getData(),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/dosen': (context) => const DosenPage(),
        '/mahasiswa': (context) => const MahasiswaPage(),
        '/mahasiswa-aktif': (context) => const MahasiswaAktifPage(),
      },
      home: const DashboardProviderPage(),
    );
  }
}