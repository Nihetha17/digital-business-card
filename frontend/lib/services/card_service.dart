import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CardService {
  static const String baseUrl = 'http://192.168.0.3:5000/api';
  Future<Map<String, dynamic>> createCard(Map<String, dynamic> cardData) async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('token');
    print("TOKEN: $token");
    final response = await http.post(
      Uri.parse('$baseUrl/cards'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(cardData),
    );

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> updateCard(Map<String, dynamic> cardData) async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('token');

    final response = await http.put(
      Uri.parse('$baseUrl/cards/me'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(cardData),
    );

    print("UPDATE STATUS: ${response.statusCode}");
    print("UPDATE BODY: ${response.body}");

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> getMyCard() async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('token');

    print("TOKEN: $token");

    final response = await http.get(
      Uri.parse('$baseUrl/cards/me'),
      headers: {'Authorization': 'Bearer $token'},
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> getPublicCard(String cardId) async {
    print("Fetching card: $cardId");

    final response = await http.get(Uri.parse('$baseUrl/cards/public/$cardId'));

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    return jsonDecode(response.body);
  }
}
