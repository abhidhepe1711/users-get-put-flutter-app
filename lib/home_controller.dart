import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'model.dart';

class UserController extends GetxController {
  var users = <UserModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  // Fetch users
  Future<void> fetchUsers() async {
    try {
      isLoading.value = true;
      final response = await http.get(
        Uri.parse('https://reqres.in/api/users?page=1'),
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': 'reqres-free-v1',
        },
      );

      log("Status Code: ${response.statusCode}");
      log("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        log("Data: $data");

        List<dynamic> userList = data['data'];
        log("User List Length: ${userList.length}");

        users.value = userList.map((e) => UserModel.fromJson(e)).toList();
      }
    } catch (e) {
      log("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Update user (PUT)
  Future<void> updateUser(int id, String name, String job) async {
    log("update user called for id $id");
    try {
      isLoading.value = true;
      log("sending put req-----");
      final response = await http.put(
        Uri.parse('https://reqres.in/api/users/$id'),
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': 'reqres-free-v1',
        },
        body: jsonEncode({
          'name': name,
          'job': job,
        }),
      );

      if (response.statusCode == 200) {
        log("Status: ${response.statusCode}");
        log("Response: ${response.body}");

        final data = jsonDecode(response.body);
        log("Updated successfully: $data");

        //  Update the local list so UI reflects changes
        int index = users.indexWhere((user) => user.id == id);
        if (index != -1) {
          users[index] = UserModel(
            id: id,
            email: users[index].email,
            firstName: name, // Replace with updated name
            lastName: users[index].lastName,
            avatar: users[index].avatar,
          );
          users.refresh(); // Important to notify UI
        }
      }
    } catch (e) {
      log("Update Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

}
