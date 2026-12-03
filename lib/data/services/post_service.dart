import 'dart:convert';

import 'package:http/http.dart' as http;

/// Service: satu-satunya bagian yang benar-benar memanggil API.
/// Mengembalikan data mentah (JSON), belum diubah jadi model.
class PostService {
  final String baseUrl;

  PostService({required this.baseUrl});

  Future<List<dynamic>> fetchPosts() async {
    final response = await http.get(Uri.parse('$baseUrl/posts'));

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat data (kode ${response.statusCode})');
    }
    return jsonDecode(response.body) as List<dynamic>;
  }
}
