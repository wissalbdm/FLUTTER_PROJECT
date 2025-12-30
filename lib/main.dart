import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/todo_bloc.dart';
import 'repositories/todo_repository.dart';
import 'services/todo_database.dart';
import 'screens/login_screen.dart';

void main() {
  // Initialisation des services
  final todoDb = TodoDatabase();
  final todoRepo = TodoRepository(todoDb);

  runApp(MyApp(repo: todoRepo));
}

class MyApp extends StatelessWidget {
  final TodoRepository repo;
  const MyApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repo,
      child: BlocProvider(
        // On crée le bloc et on lance le chargement des données immédiatement
        create: (context) => TodoBloc(repo)..add(LoadTodosEvent()),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
          home: LoginScreen(),
        ),
      ),
    );
  }
}