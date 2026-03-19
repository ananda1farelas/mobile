import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/dashboard_provider.dart';
import 'pages/dashboard_provider_page.dart';

// Dosen
import 'dosen/presentation/page/dosen_page.dart';
import 'dosen/presentation/provider/dosen_provider.dart';

// Mahasiswa - sesuaikan path dengan struktur folder kamu
import 'mahasiswa/presentation/page/mahasiswa_page.dart';
import 'mahasiswa/presentation/provider/mahasiswa_provider.dart';
import 'mahasiswa_aktif/presentation/page/mahasiswa_aktif_page.dart';
import 'mahasiswa_aktif/presentation/provider/mahasiswa_aktif_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => DashboardProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => DosenProvider()..getData(),
        ),
        ChangeNotifierProvider(
          create: (_) => MahasiswaProvider()..getData(),
        ),
        ChangeNotifierProvider(
          create: (_) => MahasiswaAktifProvider()..getData(),
        ),
      ],
      child: const MyApp(),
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