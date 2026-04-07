import 'package:hive/hive.dart';
import 'package:todo_app_using_hive/models/todo_models.dart';


class HiveService {
  final Box<TodoModels> box = Hive.box<TodoModels>('todoBox');

  List<TodoModels> getTodos() {
    return box.values.toList();
  }

  Future<void> addTodo(TodoModels todo) async {
    await box.add(todo);
  }

  Future<void> deleteTodo(int index) async {
    await box.deleteAt(index);
  }

  Future<void> updateTodo(int index, TodoModels todo) async {
    await box.putAt(index, todo);
  }
}