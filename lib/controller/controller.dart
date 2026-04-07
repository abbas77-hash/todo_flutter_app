import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:todo_app_using_hive/models/todo_models.dart';
import 'package:todo_app_using_hive/services/services.dart';

class TodoController extends GetxController{
  final HiveService hiveService = HiveService();
  final ImagePicker _picker = ImagePicker();

  var todoList = <TodoModels>[].obs;
  var selectedImagePath = "".obs;


  @override 
  void onInit(){
    super.onInit();
    loadTodos();
  }

 void loadTodos() {
    todoList.value = hiveService.getTodos();
  }

  //Image pick from gallery 

  Future<void> pickFromGallery() async {
    final XFile? image = await  _picker.pickImage(source: ImageSource.gallery,imageQuality: 80,);
    if (image !=null) selectedImagePath.value=image.path; 
  }

  // pick from camera 
  Future<void> pickFromCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera,imageQuality: 80,);
    if(image!=null ) selectedImagePath.value = image.path;
  }

  // clear selected image 
  void clearImage() {
    selectedImagePath.value='';

  }


  void addTodo(String title) async {
    final todo = TodoModels(title: title,
    imagePath: selectedImagePath.value.isEmpty
    ? null
    : selectedImagePath.value,
    );
    await hiveService.addTodo(todo);
    clearImage();
    loadTodos();
  }

    void deleteTodo(int index) async {
    await hiveService.deleteTodo(index);
    loadTodos();
  }

  void toggleTodo(int index) async {
    final todo = todoList[index];
    todo.isDone = !todo.isDone;
    await hiveService.updateTodo(index, todo);
    loadTodos();
  }
}