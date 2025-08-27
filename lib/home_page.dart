import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'edit_page.dart';
import 'home_controller.dart';

class HomePage extends StatelessWidget {
  final UserController controller = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Users')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        if (controller.users.isEmpty) {
          return Center(child: Text('No users found'));
        }
        return ListView.builder(
          itemCount: controller.users.length,
          itemBuilder: (context, index) {
            final user = controller.users[index];
            return ListTile(
              leading: CircleAvatar(backgroundImage: NetworkImage(user.avatar)),
              title: Text('${user.firstName} ${user.lastName}'),
              subtitle: Text(user.email),
              trailing: IconButton(
                icon: Icon(Icons.edit),
                // onPressed: () {
                //   log("edit button pressed---------------");
                //   Get.to(() => EditPage(userId: user.id));
                // },
                onPressed: () {
                  final user = controller.users[index];
                  Get.to(() => EditPage(
                    userId: user.id,
                    currentName: '${user.firstName} ${user.lastName}',
                    currentJob: '', // For now blank (or store if you have)
                  ));
                },

              ),
            );
          },
        );
      }),
    );
  }
}
