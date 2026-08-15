import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ContactService {
  static const String baseUrl = 'http://192.168.0.3:5000/api';
  Future<List<dynamic>> getContacts() async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('token');

    final response = await http.get(
      Uri.parse('$baseUrl/contacts'),
      headers: {'Authorization': 'Bearer $token'},
    );

    print("TOKEN: $token");
    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> saveContact(String cardId) async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('token');

    final response = await http.post(
      Uri.parse('$baseUrl/contacts/$cardId'),
      headers: {'Authorization': 'Bearer $token'},
    );

    print("SAVE STATUS: ${response.statusCode}");
    print("SAVE BODY: ${response.body}");

    return jsonDecode(response.body);
  }
}
