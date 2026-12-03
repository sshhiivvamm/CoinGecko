import 'dart:convert';
import 'package:gecko_coin/model/list_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://api.coingecko.com/api/v3/';

  Future<List<CoinListResponse>> fetchCoinList() async {
    final url = Uri.parse('$baseUrl/coins/list');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData
          .map((coinJson) => CoinListResponse.fromJson(coinJson))
          .toList();
    } else {
      throw Exception('Failed to load coin list');
    }
  }

  Future<http.Response> postRequest(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    return response;
  }
}