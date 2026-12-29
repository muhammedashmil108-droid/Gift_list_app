import 'package:hive/hive.dart';
import 'package:gift_list_app/Model/user_model.dart';

class UserService {
  
  static Box<UserModel> get userBox =>
      Hive.box<UserModel>('userBox');

  static Future<int> addUser(UserModel user) async {
    return await userBox.add(user);
  }

  static List<UserModel> getAllUsers() {
    return userBox.values.toList();
  }

  static Future<void> updateUser(
    int key,
    UserModel updatedUser,
  ) async {
    await userBox.put(key, updatedUser);
  }

  static bool isEmailExists(String email) {

    return userBox.values.any(
      (user) => user.email.toLowerCase() == email.toLowerCase(),
    );
  }

}
