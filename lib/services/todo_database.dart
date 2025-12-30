import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo.dart';

class TodoDatabase {
  static const _key = 'my_todos_list';

  // Charger les tâches depuis le téléphone
  Future<List<Todo>> getTodos() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_key);
    if (data == null) return [];

    final List decoded = jsonDecode(data);
    return decoded.map((item) => Todo.fromJson(item)).toList();
  }

  // Sauvegarder la liste entière
  Future<void> saveTodos(List<Todo> todos) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(todos.map((t) => t.toJson()).toList());
    await prefs.setString(_key, encoded);
  }
}