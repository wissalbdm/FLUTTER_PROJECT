import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/todo_bloc.dart';
import '../widgets/todo_item_widget.dart';
import 'add_todo_screen.dart';

class TodoScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Mes Tâches"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Toutes"),
              Tab(text: "En cours"),
              Tab(text: "Faites"),
            ],
          ),
        ),
        body: BlocBuilder<TodoBloc, TodoState>(
          builder: (context, state) {
            if (state.isLoading) return const Center(child: CircularProgressIndicator());

            return TabBarView(
              children: [
                _buildList(state.todos, context), // Toutes
                _buildList(state.todos.where((t) => !t.isCompleted).toList(), context), // En cours
                _buildList(state.todos.where((t) => t.isCompleted).toList(), context), // Faites
              ],
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue,
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddTodoScreen())),
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildList(List todos, BuildContext context) {
    if (todos.isEmpty) return const Center(child: Text("Rien ici !"));
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: todos.length,
      itemBuilder: (context, index) {
        final todo = todos[index];
        return TodoItemWidget(
          todo: todo,
          onToggle: () => context.read<TodoBloc>().add(UpdateTodoEvent(todo)),
          onDelete: () => context.read<TodoBloc>().add(DeleteTodoEvent(todo.id)),
        );
      },
    );
  }
}