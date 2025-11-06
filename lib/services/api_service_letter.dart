import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/letter.dart';

class ApiServiceLetter {
  static const baseUrl =
      'https://chordamesodermal-unausterely-eileen.ngrok-free.dev/api';

  // 🔹 Ambil semua surat user login
  static Future<List<Letter>> fetchLetters(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/letters'),
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'] as List;
      return data.map((e) => Letter.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat daftar surat (${response.statusCode})');
    }
  }

  // 🔹 Ambil detail satu surat berdasarkan ID
  static Future<Letter> fetchLetterDetail(String id, String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/letters/$id'),
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'];
      return Letter.fromJson(data);
    } else {
      throw Exception('Surat tidak ditemukan (${response.statusCode})');
    }
  }
}
