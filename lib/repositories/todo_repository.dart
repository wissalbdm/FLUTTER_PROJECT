import '../models/todo.dart';
import '../services/todo_database.dart';

class TodoRepository {
  final TodoDatabase db;
  TodoRepository(this.db);

  Future<List<Todo>> loadTodos() => db.getTodos();

  // Cette méthode est cruciale pour la persistance
  Future<void> syncTodos(List<Todo> todos) => db.saveTodos(todos);
}