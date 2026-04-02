import 'dart:convert';
import 'package:http/http.dart' as http;
import '../madel/game_madel.dart';

class ApiService {
  static const String baseUrl = 'https://api.taptap.com/v1';

  Future<List<Game>> fetchGames() async {
    final response = await http.get(Uri.parse('$baseUrl/games'));
    
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Game.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load games');
    }
  }
}