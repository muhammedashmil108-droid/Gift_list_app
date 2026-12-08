import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/navigations/move_page.dart';
import 'package:gift_list_app/Model/user_model.dart';
import 'package:gift_list_app/service/user_servive.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {

  final _formkey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final _resetFormKey = GlobalKey<FormState>();

  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isResetPasswordVisible = false;

  bool isLoading = false;

  // LOGIN FUNCTION
  Future<void> login() async {

    if (_formkey.currentState!.validate()) {

      setState(() {
        isLoading = true;
      });

      await Future.delayed(const Duration(seconds: 1));

      if (!mounted) return;

      final username = usernameController.text.trim();
      final password = passwordController.text.trim();

      // Get all registered users from Hive
      final users = UserService.getAllUsers();

      UserModel? loggedInUser;

      // Check username and password
      for (var user in users) {

        if (user.name.toLowerCase() == username.toLowerCase() &&
            user.password == password) {

          loggedInUser = user;
          break;
        }
      }

      setState(() {
        isLoading = false;
      });

      if (loggedInUser != null) {

        // Login successful
        Movepage.goToHomenav(context);

      } else {

        // Login failed
        showDialog(
          context: context,
          builder: (dialogContext) {

            return AlertDialog(
              title: const Text("Account Not Found"),

              content: const Text(
                "Your username or password is incorrect. "
                "Please try again or sign up first.",
              ),

              actions: [

                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text("Cancel"),
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    Movepage.goToSignup(context);
                  },
                  child: const Text("Sign Up"),
                ),
              ],
            );
          },
        );
      }
    }
  }

  // FORGOT PASSWORD FUNCTION
  void forgetPassword() {

    usernameController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();

    _resetFormKey.currentState?.reset();

    showDialog(
      context: context,

      builder: (dialogContext) {

        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {

            return AlertDialog(
              title: const Text("Reset Password"),

              content: Form(
                key: _resetFormKey,

                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: [

                    // Username
                    TextFormField(
                      controller: usernameController,

                      decoration: const InputDecoration(
                        hintText: "Enter your username",
                        prefixIcon: Icon(Icons.person_outline),
                      ),

                      validator: (value) {

                        if (value == null || value.isEmpty) {
                          return "Please enter username";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // New Password
                    TextFormField(
                      controller: newPasswordController,

                      obscureText: !isResetPasswordVisible,

                      decoration: InputDecoration(
                        hintText: "New Password",
                        prefixIcon: const Icon(Icons.lock_outline),

                        suffixIcon: IconButton(
                          icon: Icon(
                            isResetPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),

                          onPressed: () {
                            setDialogState(() {
                              isResetPasswordVisible =
                                  !isResetPasswordVisible;
                            });
                          },
                        ),
                      ),

                      validator: (value) {

                        if (value == null || value.isEmpty) {
                          return "Please enter new password";
                        } else if (!RegExp(r'^[0-9]{4}$')
                            .hasMatch(value)) {
                          return "Password must contain exactly 4 digits";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // Confirm Password
                    TextFormField(
                      controller: confirmPasswordController,

                      obscureText: !isResetPasswordVisible,

                      decoration: const InputDecoration(
                        hintText: "Confirm Password",
                        prefixIcon: Icon(Icons.lock_outline),
                      ),

                      validator: (value) {

                        if (value == null || value.isEmpty) {
                          return "Please confirm your password";
                        } else if (value != newPasswordController.text) {
                          return "Passwords do not match";
                        }

                        return null;
                      },
                    ),
                  ],
                ),
              ),

              actions: [

                // Cancel Button
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text("Cancel"),
                ),

                // Save Button
                ElevatedButton(
                  onPressed: () async {

                    if (_resetFormKey.currentState!.validate()) {

                      final username =
                          usernameController.text.trim();

                      // Find registered user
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
                          const SnackBar(
                            content: Text("Username not found"),
                          ),
                        );

                        return;
                      }

                      // Get Hive key
                      final userKey = existingUser.key;

                      if (userKey is int) {

                        // Create updated user
                        final updatedUser = UserModel(
                          name: existingUser.name,
                          email: existingUser.email,
                          password: newPasswordController.text.trim(),
                        );

                        // Update password in Hive
                        await UserService.updateUser(
                          userKey,
                          updatedUser,
                        );

                        if (!mounted) return;

                        Navigator.pop(dialogContext);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Password updated successfully!",
                            ),
                          ),
                        );

                      } else {

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Unable to update password"),
                          ),
                        );
                      }
                    }
                  },

                  child: const Text("Save"),
                ),
              ],
            );
          },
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

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Container(
          width: double.infinity,
          height: double.infinity,

          decoration: BoxDecoration(
            gradient: AppColour.backgroundGradient,
          ),

          child: SingleChildScrollView(

            child: Padding(
              padding: const EdgeInsets.all(15),

              child: Column(
                children: [

                  const SizedBox(height: 25),

                  // Gift Image
                  Image.asset(
                    'assets/images/giftbox.png',
                    height: 140,
                    width: 140,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 20),

                  // Welcome Text
                  const Text(
                    "Welcome Back!",

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "Login to continue",

                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 60),

                  // LOGIN FORM
                  Form(
                    key: _formkey,

                    child: Column(
                      children: [

                        // Username Field
                        TextFormField(
                          controller: usernameController,

                          decoration: InputDecoration(
                            hintText: "Enter your username",

                            prefixIcon: const Icon(
                              Icons.person_outline,
                            ),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          validator: (value) {

                            if (value == null || value.isEmpty) {
                              return 'Please enter username';
                            } else if (!RegExp(r'^[a-zA-Z]+$')
                                .hasMatch(value)) {
                              return "Username must contain only letters";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 10),

                        // Password Field
                        TextFormField(
                          controller: passwordController,

                          obscureText: !isPasswordVisible,

                          decoration: InputDecoration(
                            hintText: "Enter your password",

                            prefixIcon: const Icon(
                              Icons.lock_outline,
                            ),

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

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          validator: (value) {

                            if (value == null || value.isEmpty) {
                              return 'Please enter password';
                            } else if (!RegExp(r'^[0-9]{4}$')
                                .hasMatch(value)) {
                              return "Password must contain exactly 4 digits";
                            }

                            return null;
                          },
                        ),
                      ],
                    ),
                  ),

                  // Forgot Password
                  Align(
                    alignment: Alignment.centerRight,

                    child: TextButton(
                      onPressed: forgetPassword,

                      child: const Text(
                        "Forget password?",

                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.blue,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // LOGIN BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 45,

                    child: ElevatedButton(

                      onPressed: isLoading ? null : login,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: MainColour.purple,
                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      child: isLoading

                          ? const SizedBox(
                              height: 22,
                              width: 22,

                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )

                          : const Text("Login"),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // SIGN UP BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(

                      onPressed: isLoading
                          ? null
                          : () {
                              Movepage.goToSignup(context);
                            },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [

                          const Text(
                            "Don't you have any account?",

                            style: TextStyle(
                              fontSize: 15,
                            ),
                          ),

                          Text(
                            'Sign up',

                            style: TextStyle(
                              fontSize: 15,
                              color: MainColour.purple,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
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
