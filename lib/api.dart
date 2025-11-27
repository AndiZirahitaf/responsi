import 'dart:convert';

import 'package:http/http.dart' as http;

String apiUrl = "https://restaurant-api.dicoding.dev";

Future<Map<String, dynamic>> getRestaurants() async {
  final response = await http.get(Uri.parse("$apiUrl/list"));

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to load restaurant');
  }
}

Future<Map<String, dynamic>> getRestaurantDetail(String id) async {
  final response = await http.get(Uri.parse("$apiUrl/detail/$id"));

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to load restaurant detail');
  }
}
