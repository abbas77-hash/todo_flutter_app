import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_app_using_hive/controller/controller.dart';
import 'package:todo_app_using_hive/ui/widgets/add_todo.dart';
import 'package:todo_app_using_hive/ui/widgets/select_image.dart';
class MyHomePage extends StatelessWidget {
  final controller = Get.put(TodoController());
  final TextEditingController textController = TextEditingController();

  MyHomePage({super.key});
  void showImagePickerSheet() {
    Get.bottomSheet(
      SelectImage(controller: controller),
    );
  }
  // ─── Add Todo Bottom Sheet────────────────────────────
  void _showAddTodoSheet() {
    Get.bottomSheet(
      Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(Get.context!).viewInsets.bottom,
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'New Todo',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Text field
              TextField(
                controller: textController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Enter todo title...',
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Selected image preview
              Obx(() {
                if (controller.selectedImagePath.value.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        File(controller.selectedImagePath.value),
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Remove image button
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: controller.clearImage,
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(4),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
              const SizedBox(height: 16),

              Row(
                children: [
                  // Image picker button
                  OutlinedButton.icon(
                    onPressed: showImagePickerSheet,
                    icon: const Icon(Icons.image_rounded),
                    label: const Text('Add Image'),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Add todo button
                  ElevatedButton.icon(
                    onPressed: () {
                      if (textController.text.trim().isEmpty) return;
                      controller.addTodo(textController.text.trim());
                      textController.clear();
                      Get.back();
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Add Todo'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true, // allows bottom sheet to resize with keyboard
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'My Todos',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      // ─── Todo List ─────────────────────────────────────────────────────────
      body: Obx(() {
        if (controller.todoList.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_outline, size: 80, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'No todos yet!\nTap + to add one.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.todoList.length,
          itemBuilder: (context, index) {
            final todo = controller.todoList[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Image (if exists) ───────────────────────────────────
                  if (todo.imagePath != null)
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(14),
                      ),
                      child: Image.file(
                        File(todo.imagePath!),
                        height: 160,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  TitleAction(todo: todo, controller: controller,index: index,),
                ],
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddTodoSheet,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Todo'),
      ),
    );
  }
}





