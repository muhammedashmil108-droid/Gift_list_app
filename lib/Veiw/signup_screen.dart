import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/navigations/move_page.dart';

class Signupscreen extends StatefulWidget {
  const Signupscreen({super.key});

  @override
  State<Signupscreen> createState() => _SignupscreenState();
}

class _SignupscreenState extends State<Signupscreen> {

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
// SIGNUP FUNCTION
void signup() {
  if (_formKey.currentState!.validate()) {
    if (usernameController.text == 'Ashmil' &&
        emailController.text == 'ashmil@gmail.com' &&
        passwordController.text == '1234' &&
        confirmPasswordController.text == '1234') {

      Movepage.goToHomenav(context);

    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Invalid username, email or password"),
        ),
      );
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
          child:SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(15),
            
            
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              
                
              
                  // Back Button
                  IconButton(onPressed: (){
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
              
                   SizedBox(height: 15,),
              
                  //  Heading
              
                  Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    ),
              
                    SizedBox(height: 10,),
              
                    // Subtitle
              
                    Text(
                      "Join Gift List App to manage  gift ideas",
                      style: TextStyle(
              fontSize: 15,
               fontWeight: FontWeight.w600,
                          color: Colors.black54,
                      ),
                    ),
              
                    SizedBox(height: 50,),
              
                    // Full Name text feild
              
                    Text(
                      "Username*",
                      style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
                      ),
                    ),
              
                    SizedBox(height: 6,),
              
                    TextFormField(
                      controller: usernameController,
                      decoration: InputDecoration(
              hintText:"Enter your username",
                prefixIcon: Icon(Icons.person_2_outlined),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                      ),
                        validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your username";
                  } else if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value)) {
                    return "Username must contain only letters";
                  }
                  return null;
                },
              ),
                    
              
                    SizedBox(height: 12,),
              
                  // Email Textformfeild
              
               Text(
                      "Email address*",
                      style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
                      ),
                    ),
              
                    SizedBox(height: 6,),
              
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
              hintText:"Enter your email",
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                      ),
                       validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your email";
                  } else if (!RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  ).hasMatch(value)) {
               return "Please enter a valid email address";
                  }
                  return null;
                },
                    ),
              
                    SizedBox(height: 12,),
              
                    // Password textformfeild
              
                     Text(
                      "Password*",
                      style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
                      ),
                    ),
              
                    SizedBox(height: 6,),
              
                    TextFormField(
                    controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
              hintText:"Enter your password",
                prefixIcon: Icon(Icons.lock_outline),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
                      ),
                        validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your password";
                  } else if (!RegExp(r'^[0-9]{4}$').hasMatch(value)) {
                    return "Password must contain exactly 4 digits";
                  }
                  return null;
                },
                    ),
              
                      SizedBox(height: 12,),
                      Text(
                      "Confirm Password*",
                      style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
                      ),
                    ),
               SizedBox(height: 6,),
              
                    TextFormField(
                      controller: confirmPasswordController,
                      obscureText: true,
                      decoration: InputDecoration(
              hintText:"Confirm your password",
                prefixIcon: Icon(Icons.lock_outline),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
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
              
                    SizedBox(height: 45,),
              
                    // Register Account Button
              
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
              onPressed: (){
                signup();
              }, 
              style: ElevatedButton.styleFrom(
                backgroundColor: MainColour.purple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10)
                )
              ),
              child: Text(
                "Register Account",
                style: TextStyle(
                  fontSize: 16,
                ),
                )
              ),
                    ),
              
                    SizedBox(height: 20,),
              
                    // Already have an account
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
                SizedBox(height: 1,),
                TextButton(
                 onPressed: () {
  
    Movepage.goToLogin(context);
  
},
                   child: Text(
                    "Sign In",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: MainColour.purple
                      ),
                      ),
                      ),
              ],
                      ),
                    )
              
              
              
                
                ],
              ),
            ),
            ),
          )
           ),
    
  )
    );
  }
}