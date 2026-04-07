import 'package:flutter/material.dart';
import 'package:todo_app_using_hive/controller/controller.dart';
import 'package:todo_app_using_hive/models/todo_models.dart';

class TitleAction extends StatelessWidget {
  const TitleAction({
    super.key,
    required this.todo,
    required this.controller,
    required this.index
  });

  final TodoModels todo;
  final TodoController controller;
  final int index;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: todo.isDone,
        activeColor: Colors.blueAccent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        onChanged: (_) => controller.toggleTodo(index),
      ),
      title: Text(
        todo.title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          decoration:
              todo.isDone ? TextDecoration.lineThrough : null,
          color: todo.isDone ? Colors.grey : Colors.black87,
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
        onPressed: () => controller.deleteTodo(index),
      ),
    );
  }
}