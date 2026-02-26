import 'package:equatable/equatable.dart';

class ListTodosModel extends Equatable {
  const ListTodosModel({required this.todos, required this.total});

  final List<TodoModel> todos;
  final int total;

  factory ListTodosModel.fromJson(Map<String, dynamic> json) {
    List<TodoModel> todoList = [];
    for (var item in json['todos']) {
      todoList.add(TodoModel.fromJson(item));
    }
    return ListTodosModel(todos: todoList, total: json['total']);
  }

  @override
  List<Object?> get props => [todos];
}

class TodoModel extends Equatable {
  const TodoModel({
    required this.id,
    required this.todo,
    required this.completed,
    required this.userId,
  });

  final int id;
  final String todo;
  final bool completed;
  final int userId;

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'],
      todo: json['todo'],
      completed: json['completed'],
      userId: json['userId'],
    );
  }

  @override
  List<Object?> get props => [id, todo, completed, userId];
}
