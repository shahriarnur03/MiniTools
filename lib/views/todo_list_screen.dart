import 'package:flutter/material.dart';
import 'package:todo_craft/models/todo.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key, required this.todos, required this.onTodoTap});
  final List<Todo> todos;
  final Function(int) onTodoTap;

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.todos.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(widget.todos[index].title),
          trailing: Icon(
            widget.todos[index].isCompleted
            ? Icons.check_box
            : Icons.check_box_outline_blank
          ),
          onTap: () => widget.onTodoTap(index),
        );
      },
    );
  }
}
