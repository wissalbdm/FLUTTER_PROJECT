import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class TodoApiService {
  final String baseUrl = "https://reqres.in/api";

  Future<bool> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login"),
        body: {"email": email, "password": password},
      ).timeout(const Duration(seconds: 10));
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // Ajout de la méthode register qui manquait
  Future<void> register(User user) async {
    try {
      await http.post(
        Uri.parse("$baseUrl/register"),
        body: {"email": user.email, "password": user.password},
      ).timeout(const Duration(seconds: 10));
    } catch (e) {
      throw Exception("Erreur d'inscription réseau");
    }
  }
}