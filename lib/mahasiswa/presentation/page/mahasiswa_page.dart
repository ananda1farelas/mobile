import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/mahasiswa_provider.dart';
import '../widget/mahasiswa_widget.dart';

class MahasiswaPage extends ConsumerStatefulWidget {
  const MahasiswaPage({super.key});

  @override
  ConsumerState<MahasiswaPage> createState() => _MahasiswaPageState();
}

class _MahasiswaPageState extends ConsumerState<MahasiswaPage> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(mahasiswaNotifierProvider.notifier).loadMahasiswaList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(mahasiswaNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
      ),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Error: $err")),
        data: (mahasiswaList) {
          return ListView.builder(
            itemCount: mahasiswaList.length,
            itemBuilder: (context, index) {
              return MahasiswaWidget(
                mahasiswa: mahasiswaList[index],
              );
            },
          );
        },
      ),
    );
  }
}