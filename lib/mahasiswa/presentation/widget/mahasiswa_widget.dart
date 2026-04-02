import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/mahasiswa_model.dart';
import '../provider/mahasiswa_provider.dart';

class MahasiswaWidget extends ConsumerWidget {
  final MahasiswaModel mahasiswa;

  const MahasiswaWidget({super.key, required this.mahasiswa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<List<Color>> gradients = [
      [const Color(0xFF11998e), const Color(0xFF38ef7d)],
      [const Color(0xFF4776E6), const Color(0xFF8E54E9)],
      [const Color(0xFFf857a4), const Color(0xFFff5858)],
      [const Color(0xFFf7971e), const Color(0xFFffd200)],
      [const Color(0xFF6C63FF), const Color(0xFF48C6EF)],
    ];

    final colors = gradients[mahasiswa.id % gradients.length];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colors[0].withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: colors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(
                  '${mahasiswa.id}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 14),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mahasiswa.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D2D2D),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.email_outlined,
                          size: 13, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          mahasiswa.email,
                          style: const TextStyle(fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 🔥 BUTTON SAVE
            IconButton(
              icon: const Icon(Icons.bookmark_add),
              onPressed: () {
                ref
                    .read(mahasiswaNotifierProvider.notifier)
                    .saveSelectedMahasiswa(mahasiswa);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Mahasiswa disimpan"),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}