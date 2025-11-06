import 'package:flutter/material.dart';
import '../models/letter.dart';
import '../services/api_service_letter.dart';
import 'surat_detail_page.dart';

class SuratKeluarPage extends StatefulWidget {
  final String token;
  const SuratKeluarPage({super.key, required this.token});

  @override
  State<SuratKeluarPage> createState() => _SuratKeluarPageState();
}

class _SuratKeluarPageState extends State<SuratKeluarPage> {
  late Future<List<Letter>> _futureLetters;
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    _futureLetters = ApiServiceLetter.fetchLetters(widget.token);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF80B8FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Surat Keluar",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: 'Cari surat...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) =>
                    setState(() => searchQuery = value.toLowerCase()),
              ),
              const SizedBox(height: 15),
              Expanded(
                child: FutureBuilder<List<Letter>>(
                  future: _futureLetters,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Center(child: Text('Tidak ada surat masuk'));
                    }

                    // Filter surat masuk berdasarkan kategori
                    final suratMasuk = snapshot.data!
                        .where(
                          (l) =>
                              l.kategori.toLowerCase() == 'keluar' &&
                              (l.perihal.toLowerCase().contains(searchQuery) ||
                                  l.nomorSurat.toLowerCase().contains(
                                    searchQuery,
                                  )),
                        )
                        .toList();

                    if (suratMasuk.isEmpty) {
                      return const Center(
                        child: Text('Tidak ada surat masuk ditemukan'),
                      );
                    }

                    return ListView.builder(
                      itemCount: suratMasuk.length,
                      itemBuilder: (context, index) {
                        final letter = suratMasuk[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(letter.perihal),
                            subtitle: Text(letter.nomorSurat),
                            trailing: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => SuratDetailPage(
                                      letter: letter,
                                      token: widget.token,
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue[700],
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: const Text(
                                'Lihat',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
