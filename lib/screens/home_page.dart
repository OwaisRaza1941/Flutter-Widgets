import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:widgets/controller/image_picker_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ImagePickerController controller = Get.put(ImagePickerController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text('Home Page'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(() {
              return GestureDetector(
                onTap: () async {
                  await controller.imagePick();
                },
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: controller.imagePath.value.isEmpty
                      ? null
                      : FileImage(File(controller.imagePath.value)),
                  child: controller.imagePath.value.isEmpty
                      ? Icon(Icons.camera_alt, size: 30, color: Colors.grey)
                      : null,
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
