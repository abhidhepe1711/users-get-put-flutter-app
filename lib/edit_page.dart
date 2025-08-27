import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import 'home_controller.dart';

class EditPage extends StatelessWidget {
  final int userId;
  final String currentName;
  final String currentJob;
  final UserController controller = Get.find();

  final nameController = TextEditingController();
  final jobController = TextEditingController();


  EditPage({
    required this.userId,
    required this.currentName,
    required this.currentJob,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ Prefill values
    nameController.text = currentName;
    jobController.text = currentJob;

    return Scaffold(
      appBar: AppBar(title: Text('Edit User')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: jobController,
              decoration: InputDecoration(labelText: 'Job'),
            ),
            SizedBox(height: 20),
            Obx(() {
              if (controller.isLoading.value) {
                return CircularProgressIndicator();
              }
              return ElevatedButton(
                onPressed: () async {
                  await controller.updateUser(
                    userId,
                    nameController.text,
                    jobController.text,
                  );
                  Get.back();
                },
                child: Text('Update'),
              );
            }),
          ],
        ),
      ),
    );
  }
}
