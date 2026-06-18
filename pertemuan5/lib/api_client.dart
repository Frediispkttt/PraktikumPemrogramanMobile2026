import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'main.dart' show Catatan;

class ApiClient {
  ApiClient._(); // Private constructor
  static final ApiClient instance = ApiClient._(); // Singleton instance

  // Konfigurasi Server API
  static const String _baseUrl = 'https://api-catatan.test/api'; // Sesuaikan dengan URL server Anda
  static const String _apiKey = 'rahasia123'; // Header kustom API Key

  // Helper kumpulan header wajib untuk setiap request
  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'X-API-Key': _apiKey,
      };

  // Helper untuk memvalidasi Response HTTP dan menangani Error Jaringan
  dynamic _returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return jsonDecode(response.body);
      case 400:
        throw Exception('Request tidak valid (Bad Request)');
      case 401:
        throw Exception('Tidak ada hak akses (Unauthorized / API Key Salah)');
      case 404:
        throw Exception('Resource tidak ditemukan (Not Found)');
      case 422:
        final errors = jsonDecode(response.body)['errors'];
        throw Exception('Validasi gagal: $errors');
      case 500:
      default:
        throw Exception('Terjadi kesalahan pada server (Error ${response.statusCode})');
    }
  }

  // =====================================================================
  // OPERASI CRUD JARINGAN (REST API OPERATIONS)
  // =====================================================================

  // READ (GET): Mengambil semua catatan dari server
  Future<List<Catatan>> getAll() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/catatan'), headers: _headers)
          .timeout(const Duration(seconds: 10)); // Mencegah request menggantung

      final json = _returnResponse(response);
      final List data = json['data'];
      return data.map((e) => Catatan.fromJson(e)).toList();
    } on SocketException {
      throw Exception('Tidak ada koneksi internet. Silakan periksa jaringan Anda.');
    } on http.ClientException {
      throw Exception('Gagal terhubung ke server API.');
    }
  }

  // CREATE (POST): Mengirim data catatan baru ke server
  Future<Catatan> insert(Catatan c) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/catatan'),
            headers: _headers,
            body: jsonEncode(c.toJson()), // Serialisasi objek ke string JSON
          )
          .timeout(const Duration(seconds: 10));

      final json = _returnResponse(response);
      return Catatan.fromJson(json['data']);
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    }
  }

  // UPDATE (PUT): Memperbarui catatan lama di server berdasarkan ID
  Future<Catatan> update(Catatan c) async {
    try {
      final response = await http
          .put(
            Uri.parse('$_baseUrl/catatan/${c.id}'),
            headers: _headers,
            body: jsonEncode(c.toJson()),
          )
          .timeout(const Duration(seconds: 10));

      final json = _returnResponse(response);
      return Catatan.fromJson(json['data']);
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    }
  }

  // DELETE: Menghapus catatan di server berdasarkan ID
  Future<void> delete(int id) async {
    try {
      final response = await http
          .delete(Uri.parse('$_baseUrl/catatan/$id'), headers: _headers)
          .timeout(const Duration(seconds: 10));

      _returnResponse(response);
    } on SocketException {
      throw Exception('Tidak ada koneksi internet.');
    }
  }
}