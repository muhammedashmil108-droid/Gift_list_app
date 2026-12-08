
import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/navigations/move_page.dart';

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

  // Loading variable
  bool isLoading = false;

  // LOGIN FUNCTION
  Future<void> login() async {
    if (_formkey.currentState!.validate()) {

      // Start loading
      setState(() {
        isLoading = true;
        
      });

      // Temporary loading delay
      await Future.delayed(Duration(seconds: 2));

      if (!mounted) return;

      // Stop loading
      setState(() {
        isLoading = false;
      });

      if (usernameController.text == 'Ashmil' &&
          passwordController.text == '1234') {

        Movepage.goToHomenav(context);

      } else {
        showDialog(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              title: Text("Account Not Found"),
              content: Text(
                "You don't have an account. Please sign up first!\n\n"
                "Your username or password is incorrect. Please try again.",
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: Text("Cancel"),
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    Movepage.goToSignup(context);
                  },
                  child: Text("Sign Up"),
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
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text("Reset Password"),

              content: Form(
                key: _resetFormKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    // Username
                    TextFormField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        hintText: "Enter your username",
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter username";
                        } else if (value != 'Ashmil') {
                          return "Username not found";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 15),

                    // New Password
                    TextFormField(
                      controller: newPasswordController,
                      obscureText: !isResetPasswordVisible,
                      decoration: InputDecoration(
                        hintText: "New Password",
                        prefixIcon: Icon(Icons.lock_outline),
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
                        } else if (value.length < 4) {
                          return "Password must contain at least 4 characters";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 15),

                    // Confirm Password
                    TextFormField(
                      controller: confirmPasswordController,
                      obscureText: !isResetPasswordVisible,
                      decoration: InputDecoration(
                        hintText: "Confirm Password",
                        prefixIcon: Icon(Icons.lock_outline),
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
                          return "Please confirm your password";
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
                    Navigator.pop(context);
                  },
                  child: Text("Cancel"),
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Save"),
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

          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(15),

                child: Column(
                  children: [

                    SizedBox(height: 25),

                    // Gift Image
                    Image.asset(
                      'assets/images/giftbox.png',
                      height: 140,
                      width: 140,
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: 20),

                    // Welcome Text
                    Text(
                      "Welcome Back!",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(height: 12),

                    Text(
                      "Login to continue",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(height: 60),

                    Form(
                      key: _formkey,
                      child: Column(
                        children: [

                          // Username TextFormField
                          TextFormField(
                            controller: usernameController,
                            decoration: InputDecoration(
                              hintText: "Enter your username",
                              prefixIcon: Icon(Icons.person_outline),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter username';
                              } else if (!RegExp(r'^[a-zA-Z]+$')
                                  .hasMatch(value)) {
                                return "username must contain only letter";
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 10),

                          // Password TextFormField
                          TextFormField(
                            controller: passwordController,
                            obscureText: !isPasswordVisible,
                            decoration: InputDecoration(
                              hintText: "Enter your password",
                              prefixIcon: Icon(Icons.lock_outline),

                              suffixIcon: IconButton(
                                icon: Icon(
                                  isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isPasswordVisible = !isPasswordVisible;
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
                        onPressed: () {
                          forgetPassword();
                        },
                        child: Text(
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

                    SizedBox(height: 30),

                    // Login Button
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                login();
                              },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: MainColour.purple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        // Loading Indicator
                        child: isLoading
                            ? SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text("Login"),
                      ),
                    ),

                    SizedBox(height: 20),

                    // Sign Up Button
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
                            Text(
                              "Don't you have any account?",
                              style: TextStyle(fontSize: 15),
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
      ),
    );
  }
}
