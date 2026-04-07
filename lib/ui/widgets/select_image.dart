import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_app_using_hive/controller/controller.dart';
import 'package:todo_app_using_hive/ui/widgets/source_option.dart';

class SelectImage extends StatelessWidget {
  const SelectImage({
    super.key,
    required this.controller,
  });

  final TodoController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Select Image',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Gallery
              ImageSourceOPtion(icon: Icons.photo_library_rounded, label: 'Gallery', color: Colors.blueAccent, onTap: () {
                  Get.back();
                  controller.pickFromGallery();
                }),
              // Camera
              ImageSourceOPtion(icon: Icons.camera_alt_rounded, label: 'Camera', color: Colors.green, onTap: () {
                  Get.back();
                  controller.pickFromCamera();
                }),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}