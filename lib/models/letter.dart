class Letter {
  final int id;
  final String nomorSurat;
  final String perihal;
  final String kategori;
  final String filePath;

  Letter({
    required this.id,
    required this.nomorSurat,
    required this.perihal,
    required this.kategori,
    required this.filePath,
  });

  factory Letter.fromJson(Map<String, dynamic> json) {
    return Letter(
      id: json['id'],
      nomorSurat: json['nomor_surat'] ?? '',
      perihal: json['perihal'] ?? '',
      kategori: json['kategori'] ?? '',
      filePath: json['file_path'] ?? '',
    );
  }
}
