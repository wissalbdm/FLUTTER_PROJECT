import 'package:uuid/uuid.dart';

class Todo {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;

  Todo({String? id, required this.title, this.description = '', this.isCompleted = false})
      : id = id ?? const Uuid().v4();

  // Très important pour le BLoC
  Todo copyWith({String? id, String? title, String? description, bool? isCompleted}) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'title': title, 'description': description, 'isCompleted': isCompleted};
  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
      id: json['id'], title: json['title'], description: json['description'], isCompleted: json['isCompleted']
  );
}