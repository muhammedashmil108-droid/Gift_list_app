import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/navigations/move_page.dart';
import 'package:gift_list_app/Model/user_model.dart';
import 'package:gift_list_app/Service/user_servive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gift_list_app/Controller/gift_controller.dart';

class Signupscreen extends StatefulWidget {
  const Signupscreen({super.key});

  @override
  State<Signupscreen> createState() => _SignupscreenState();
}

class _SignupscreenState extends State<Signupscreen> {

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  // Loading variable
  bool isLoading = false;

  final _formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  //signup function
  Future<void> signup() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {

      //get entered email
      final email = emailController.text.trim().toLowerCase();

      // CHECK WHETHER EMAIL ALREADY EXISTS
      final existingUser = UserService.isEmailExists(email);

      if (existingUser) {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Email already registered"),
            backgroundColor: Colors.red,
          ),
        );

      } else {

        // create  user model
        final newUser = UserModel(
          name: usernameController.text.trim(),
          email: email,
          password: passwordController.text,
        );

        // save user in hive
        // GET UNIQUE USER ID
        final userId = await UserService.addUser(newUser);

        // save login status in shared preferences
        final prefs = await SharedPreferences.getInstance();

        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('loggedInUser', newUser.name);

        // save unique user id
        await prefs.setInt('loggedInUserId', userId);

        // LOAD GIFTS OF THE NEW USER
        GiftController.loadUserGifts(userId);

        if (!mounted) return;

        // SUCCESS MESSAGE
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Account created successfully!"),
            backgroundColor: Colors.green,
          ),
        );

        // NAVIGATE TO HOME
        Movepage.goToHomenav(context);
      }

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Registration failed: $e"),
          backgroundColor: Colors.red,
        ),
      );

    } finally {

      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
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
            child: Padding(
              padding: EdgeInsets.all(15),

              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // BACK BUTTON
                    IconButton(
                      onPressed: () {
                        Movepage.goToLoginpageback(context);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        size: 28,
                        color: Colors.black,
                      ),
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                    ),

                    SizedBox(height: 15),

                    // HEADING
                    Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(height: 10),

                    // SUBTITLE
                    Text(
                      "Join Gift List App to manage gift ideas",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54,
                      ),
                    ),

                    SizedBox(height: 50),

                    // USERNAME
                    Text(
                      "Username*",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 6),

                    TextFormField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        hintText: "Enter your username",
                        prefixIcon: Icon(Icons.person_2_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your username";
                        } else if (!RegExp(r'^[a-zA-Z]+$')
                            .hasMatch(value.trim())) {
                          return "Username must contain only letters";
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: 12),

                    // EMAIL
                    Text(
                      "Email address*",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 6),

                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: "Enter your email",
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email";
                        } else if (!RegExp(
                          r'^[\w.-]+@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value.trim())) {
                          return "Please enter a valid email address";
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: 12),

                    // PASSWORD
                    Text(
                      "Password*",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 6),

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
                          return "Please enter your password";
                        } else if (!RegExp(r'^[0-9]{4}$')
                            .hasMatch(value)) {
                          return "Password must contain exactly 4 digits";
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: 12),

                    // CONFIRM PASSWORD
                    Text(
                      "Confirm Password*",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 6),

                    TextFormField(
                      controller: confirmPasswordController,
                      obscureText: !isConfirmPasswordVisible,
                      decoration: InputDecoration(
                        hintText: "Confirm your password",
                        prefixIcon: Icon(Icons.lock_outline),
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
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please confirm your password";
                        } else if (value != passwordController.text) {
                          return "Password does not match";
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: 45),

                    // REGISTER ACCOUNT BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : signup,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: MainColour.purple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        // LOADING INDICATOR
                        child: isLoading
                            ? SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                "Register Account",
                                style: TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                      ),
                    ),

                    SizedBox(height: 20),

                    // ALREADY HAVE AN ACCOUNT
                    Center(
                      child: Column(
                        children: [

                          Text(
                            "Already have an account?",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),

                          SizedBox(height: 1),

                          TextButton(
                            onPressed: () {
                              Movepage.goToLogin(context);
                            },
                            child: Text(
                              "Sign In",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: MainColour.purple,
                              ),
                            ),
                          ),
                        ],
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