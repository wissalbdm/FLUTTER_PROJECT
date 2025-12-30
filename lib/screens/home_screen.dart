import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/todo_bloc.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          final total = state.todos.length;
          final completed = state.todos.where((t) => t.isCompleted).length;

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Total des tâches: $total", style: TextStyle(fontSize: 20)),
                Text("Terminées: $completed", style: TextStyle(fontSize: 20, color: Colors.green)),
              ],
            ),
          );
        },
      ),
    );
  }
}