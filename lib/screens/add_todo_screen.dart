import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/todo_bloc.dart';
import '../models/todo.dart';

class AddTodoScreen extends StatelessWidget {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nouvelle Tâche")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Titre", border: OutlineInputBorder())
            ),
            const SizedBox(height: 15),
            TextField(
                controller: descController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: "Description (Optionnel)", border: OutlineInputBorder())
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () {
                  if (titleController.text.isNotEmpty) {
                    final todo = Todo(
                      title: titleController.text,
                      description: descController.text,
                    );
                    context.read<TodoBloc>().add(AddTodoEvent(todo));
                    Navigator.pop(context);
                  }
                },
                child: const Text("AJOUTER", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }
}