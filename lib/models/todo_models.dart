import 'package:hive/hive.dart';
part 'todo_models.g.dart';


@HiveType(typeId: 0)

class TodoModels extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  bool isDone;

  @HiveField(2)
  String? imagePath;


  TodoModels({required this.title,this.isDone=false, this.imagePath});
   
}