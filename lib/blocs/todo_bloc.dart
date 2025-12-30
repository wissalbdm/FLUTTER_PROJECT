import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/todo.dart';
import '../repositories/todo_repository.dart';

// --- EVENTS ---
abstract class TodoEvent {}
class LoadTodosEvent extends TodoEvent {}
class AddTodoEvent extends TodoEvent {
  final Todo todo;
  AddTodoEvent(this.todo);
}
class UpdateTodoEvent extends TodoEvent {
  final Todo todo;
  UpdateTodoEvent(this.todo);
}
class DeleteTodoEvent extends TodoEvent {
  final String id;
  DeleteTodoEvent(this.id);
}

// --- STATE ---
class TodoState {
  final List<Todo> todos;
  final bool isLoading;
  TodoState({this.todos = const [], this.isLoading = false});
}

// --- BLOC ---
class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repo;

  TodoBloc(this.repo) : super(TodoState(isLoading: true)) {
    // Chargement initial
    on<LoadTodosEvent>((event, emit) async {
      emit(TodoState(isLoading: true, todos: state.todos));
      final todos = await repo.loadTodos();
      emit(TodoState(isLoading: false, todos: todos));
    });

    // Ajouter une tâche
    on<AddTodoEvent>((event, emit) async {
      final newList = List<Todo>.from(state.todos)..add(event.todo);
      await repo.syncTodos(newList);
      emit(TodoState(todos: newList));
    });

    // Modifier une tâche (Check/Uncheck)
    on<UpdateTodoEvent>((event, emit) async {
      final newList = state.todos.map((t) {
        return t.id == event.todo.id ? t.copyWith(isCompleted: !t.isCompleted) : t;
      }).toList();
      await repo.syncTodos(newList);
      emit(TodoState(todos: newList));
    });

    // Supprimer une tâche
    on<DeleteTodoEvent>((event, emit) async {
      final newList = state.todos.where((t) => t.id != event.id).toList();
      await repo.syncTodos(newList);
      emit(TodoState(todos: newList));
    });
  }
}