import 'package:hive/hive.dart';
import 'package:gift_list_app/Model/user_model.dart';

class UserService {

  // Get User Box
  static Box<UserModel> get _userBox =>
      Hive.box<UserModel>('userBox');


  // CREATE - Add User
  static Future<int> addUser(UserModel user) async {
    return await _userBox.add(user);
  }


  // READ - Get All Users
  static List<UserModel> getAllUsers() {
    return _userBox.values.toList();
  }


  // READ - Get User By Email
  static UserModel? getUserByEmail(String email) {

    try {
      return _userBox.values.firstWhere(
        (user) => user.email.toLowerCase() == email.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }


  // UPDATE - Update User
  static Future<void> updateUser(
    int key,
    UserModel updatedUser,
  ) async {
    await _userBox.put(key, updatedUser);
  }


  // DELETE - Delete One User
  static Future<void> deleteUser(int key) async {
    await _userBox.delete(key);
  }


  // DELETE - Delete All Users
  static Future<void> deleteAllUsers() async {
    await _userBox.clear();
  }


  // CHECK - Email Already Exists
  static bool isEmailExists(String email) {

    return _userBox.values.any(
      (user) => user.email.toLowerCase() == email.toLowerCase(),
    );
  }

}
