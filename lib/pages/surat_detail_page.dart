import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/letter.dart';

class SuratDetailPage extends StatelessWidget {
  final Letter letter;
  final String token;

  const SuratDetailPage({super.key, required this.letter, required this.token});

  Future<void> _openPdf(BuildContext context) async {
    // Gabungkan path relatif dengan base URL
    final fullUrl =
        "https://chordamesodermal-unausterely-eileen.ngrok-free.dev/storage/${letter.filePath}";

    final uri = Uri.parse(fullUrl);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Gagal membuka file PDF")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(letter.perihal),
        backgroundColor: const Color(0xFF80B8FF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Nomor Surat: ${letter.nomorSurat}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              "Kategori: ${letter.kategori}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _openPdf(context),
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text("Lihat File PDF"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
