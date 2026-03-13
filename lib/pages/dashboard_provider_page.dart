import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/dashboard_provider.dart';
import '../dosen/presentation/page/dosen_page.dart';

class DashboardProviderPage extends StatelessWidget {
  const DashboardProviderPage({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<DashboardProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Provider"),
      ),

      body: provider.currentIndex == 0
          ? const Center(child: Text("Dashboard Home"))
          : const DosenPage(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: provider.currentIndex,
        onTap: (index) {
          provider.changeIndex(index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: "Dosen",
          ),
        ],
      ),
    );
  }
}