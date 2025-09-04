import 'package:todo_craft/models/todo.dart';

class TodoController {
  List<Todo> todos = [];

  void addTodo(String title, String description) {
    final newTodo = Todo(
      id: DateTime.now().toString(),
      title: title,
      description: description,
      isCompleted: false,
    );
    todos.add(newTodo);
  }

  void deleteTodo(String id) {
    todos.removeWhere((item) => item.id == id);
  }

  Todo getTodoById(String id) {
    return todos.firstWhere((item) => item.id == id);
  }
}
