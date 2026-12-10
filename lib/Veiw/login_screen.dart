import 'package:flutter/material.dart';
import 'package:gift_list_app/service/user_servive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/navigations/move_page.dart';
import 'package:gift_list_app/Model/user_model.dart';

class Loginscreen extends StatefulWidget {
   const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final _formkey = GlobalKey<FormState>();
  final _resetFormKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Separate controller for forgot password
  final resetUsernameController = TextEditingController();

  bool isPasswordVisible = false;
  bool isNewPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool isLoading = false;

  // LOGIN FUNCTION
  Future<void> login() async {
    if (!_formkey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    final users = UserService.getAllUsers();

    UserModel? loggedInUser;

    for (var user in users) {
      if (user.name.toLowerCase() == username.toLowerCase() &&
          user.password == password) {
        loggedInUser = user;
        break;
      }
    }

    if (loggedInUser != null) {
      // SAVE LOGIN STATUS
      final prefs = await SharedPreferences.getInstance();

      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('loggedInUser', loggedInUser.name);

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      Movepage.goToHomenav(context);
    } else {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      // ORIGINAL ERROR POPUP
      showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title:  Text(
              'Login Failed',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            content:  Text(
              'Invalid username or password.\nPlease sign up to create an account.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child:  Text('OK'),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  Movepage.goToSignup(context);
                },
                child:  Text('Sign Up'),
              ),
            ],
          );
        },
      );
    }
  }

  // FORGOT PASSWORD
  void forgetPassword() {
    resetUsernameController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title:  Text(
            'Reset Password',
            textAlign: TextAlign.center,
          ),
          content: Form(
            key: _resetFormKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: resetUsernameController,
                  decoration:  InputDecoration(
                    labelText: 'Username',
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter username';
                    }
                    return null;
                  },
                ),

                 SizedBox(height: 15),

                TextFormField(
                  controller: newPasswordController,
                  obscureText: !isNewPasswordVisible,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'New Password',
                    prefixIcon:  Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isNewPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          isNewPasswordVisible =
                              !isNewPasswordVisible;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.length != 4) {
                      return 'Password must contain 4 digits';
                    }

                    if (!RegExp(r'^[0-9]{4}$').hasMatch(value)) {
                      return 'Enter only 4 digits';
                    }

                    return null;
                  },
                ),

                 SizedBox(height: 15),

                TextFormField(
                  controller: confirmPasswordController,
                  obscureText: !isConfirmPasswordVisible,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Confirm Password',
                    prefixIcon:  Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isConfirmPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          isConfirmPasswordVisible =
                              !isConfirmPasswordVisible;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirm your password';
                    }

                    if (value != newPasswordController.text) {
                      return 'Password does not match';
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child:  Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () async {
                if (!_resetFormKey.currentState!.validate()) {
                  return;
                }

                final username =
                    resetUsernameController.text.trim();

                final users = UserService.getAllUsers();

                UserModel? existingUser;

                for (var user in users) {
                  if (user.name.toLowerCase() ==
                      username.toLowerCase()) {
                    existingUser = user;
                    break;
                  }
                }

                if (existingUser == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text('Username not found'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                final userKey = existingUser.key;

                if (userKey is! int) {
                  return;
                }

                final updatedUser = UserModel(
                  name: existingUser.name,
                  email: existingUser.email,
                  password: newPasswordController.text.trim(),
                );

                await UserService.updateUser(
                  userKey,
                  updatedUser,
                );

                if (!mounted) return;

                
                Navigator.pop(context); 

                ScaffoldMessenger.of(context).showSnackBar(
                   SnackBar(
                    content: Text(
                      'Password changed successfully',
                    ),
               
                  ),
                );
              },
              child:  Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    resetUsernameController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: AppColour.backgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding:  EdgeInsets.all(25),
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                   SizedBox(height: 45),

                  Image.asset(
                    'assets/images/giftbox.png',
                    height: 130,
                  ),

                   SizedBox(height: 20),

                   Text(
                    'Welcome Back!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                   SizedBox(height: 8),

                   Text(
                    'Login to your Gift List Account',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                    ),
                  ),

                   SizedBox(height: 45),

                  TextFormField(
                    controller: usernameController,
                    decoration: InputDecoration(
                      hintText: 'Username',
                      prefixIcon:  Icon(Icons.person),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter username';
                      }
                      return null;
                    },
                  ),

                   SizedBox(height: 20),

                  TextFormField(
                    controller: passwordController,
                    obscureText: !isPasswordVisible,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      prefixIcon:  Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            isPasswordVisible =
                                !isPasswordVisible;
                          });
                        },
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter password';
                      }
                      return null;
                    },
                  ),

                   SizedBox(height: 10),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: forgetPassword,
                      child:  Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),

                   SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MainColour.purple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: isLoading
                          ?  CircularProgressIndicator()
                          :  Text(
                              'LOGIN',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                   SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          color: Colors.black,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Movepage.goToSignup(context);
                        },
                        child:  Text(
                          'Sign Up',
                          style: TextStyle(
                            color: MainColour.purple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
