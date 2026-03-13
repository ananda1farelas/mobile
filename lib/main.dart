import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/dashboard_provider.dart';
import 'pages/dashboard_provider_page.dart';
import 'dosen/presentation/page/dosen_page.dart';
import 'dosen/presentation/provider/dosen_provider.dart';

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

      // TAMBAHKAN INI
      routes: {
        '/dosen': (context) => const DosenPage(),
      },

      home: const DashboardProviderPage(),
    );
  }
}