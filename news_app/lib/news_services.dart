import 'dart:convert';
import 'package:news_app/news_model.dart';
import 'package:http/http.dart' as http;

class NewsServices {
  static const String _apiKey = '4e8e2c7e318644f9bcbda8b9951794f1';
  static const String _baseUrl = 'https://newsapi.org/v2';

  Future<List<NewsModel>> fetchSources() async {
    //Endpoint source: https://newsapi.org/v2/sources

    final uri = Uri.parse(
      '$_baseUrl/sources'
      '?apiKey=$_apiKey',
    );

    final response = await http.get(
      uri,
      headers: {
        'Content-type': 'application/json',
        'Accept': 'application/json',
      },
    ).timeout(
      const Duration(seconds: 10),
      onTimeout: () => throw Exception('Request Timeout. Periksa koneksi internet Anda'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      //Response source menggunakan key "sources" bukan "articles"
      if (data['status'] == 'ok') {
        final List<dynamic> sourcesJson = data['source'];

        return sourcesJson.map((json) => NewsModel.fromJson(json)).where((source) => source.name != '[Removed]').toList();
      } else {
        throw Exception('NewsAPI error: ${data['message']}');
      }
    } else if (response.statusCode == 401) {
      throw Exception('API Key tidak valid. Periksa kembali _apiKey di news_service.dart');
    } else {
      throw Exception('Gagal memuat sources. Status: ${response.statusCode}');
    }
  }
}