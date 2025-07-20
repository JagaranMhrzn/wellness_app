import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:wellness_app/core/services/auth_service.dart';
import '../../../../common/widget/social_auth_button.dart';
import '../../../../core/config/routes/route_name.dart';
import '../../../../core/services/firestore_service.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _isLoading = false;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  /// Registers a new user using email and password, then stores user data in Firestore.
  ///
  /// This function handles the user sign-up process in the following steps:
  ///
  /// 1. **Form Validation**:
  ///    - Validates the input form using [_formKey].
  ///    - Saves the form state if validation passes.
  ///
  /// 2. **Firebase Authentication**:
  ///    - Creates a new user using [AuthService.createUserWithEmailAndPassword] with the provided
  ///      email and password.
  ///
  /// 3. **User Verification**:
  ///    - Verifies that the user has been successfully created and has a valid email.
  ///
  /// 4. **Firestore User Insertion**:
  ///    - If the user is valid, inserts the new user data into Firestore using [FireStoreService.insertNewUserData].
  ///    - The inserted data includes: `email`, `full name`, and `UUID`.
  ///
  /// 5. **Navigation & Feedback**:
  ///    - On successful registration, navigates the user to the content preference screen.
  ///    - Shows a success message using a [SnackBar].
  ///    - If registration fails at any point, displays an error message.
  ///
  /// Notes:
  /// - By default, users signing up via the mobile app are assigned the role of **customer**.
  ///
  /// Example:
  /// ```dart
  /// _signUp(); // Called on user sign-up button press
  /// ```
  void _signUp() async {
    setState(() {
      _isLoading = true;
    });
    bool isFormValidate = _formKey.currentState?.validate() ?? false;
    if (isFormValidate) {
      _formKey.currentState!.save();

      /// step 1: create user with email and password - at firebase authentications
      User? user = await AuthService().createUserWithEmailAndPassword(
        email: _emailController.text,
        password: _passwordController.text,
      );

      /// step 2: check if user authenticate successfully & has user data then,
      /// store those user to cloud firestore
      /// Else, display message for user as registration failed
      if (user?.email != null) {
        /// step 3: store those user to cloud firestore
        await FireStoreService().insertNewUserData(
          email: user!.email!,
          name: _fullNameController.text ?? '',
          uuid: user.uid ?? '',
        );

        /// update fcm token of current device based on user
        await FireStoreService().updateCurrentUserFCMToken(user.email!);

        /// step: by default from mobile app, if user sign up then, those user role are
        /// customer, so redirect to customer preference selection view
        Navigator.of(context).pushNamed(RouteName.contentPreferenceScreenRoute);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('User created successfully !')));
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to create new user')));
      }
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Start your wellness journey today.',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _fullNameController,
                    decoration: const InputDecoration(
                      hintText: 'Enter your full name',
                      prefixIcon: Icon(Icons.person, color: Colors.white70),
                    ),
                    validator: (e) {
                      if ((e ?? '').isEmpty) {
                        return 'Full name is required';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: _emailController,
                    validator: (e) {
                      if ((e ?? '').isEmpty) {
                        return 'Email is required';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      hintText: 'Enter your email',
                      prefixIcon: Icon(Icons.email, color: Colors.white70),
                    ),
                  ),
                  TextFormField(
                    obscureText: true,
                    controller: _passwordController,
                    validator: (e) {
                      if ((e ?? '').isEmpty) {
                        return 'Password is required';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      hintText: 'Enter your password',
                      prefixIcon: Icon(Icons.lock, color: Colors.white70),
                      suffixIcon: Icon(
                        Icons.visibility_off,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: true,
                        onChanged: (_) {},
                        activeColor: Colors.white,
                      ),
                      const Text("Remember me"),
                    ],
                  ),
                  if (_isLoading) ...{
                    const Center(child: CircularProgressIndicator()),
                  } else ...{
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => _signUp(),
                        child: const Text("Sign up"),
                      ),
                    ),
                    const Center(child: Text("Or")),
                    SocialAuthButton(
                      icon: FontAwesomeIcons.google,
                      label: "Google",
                      bgColor: Color(0xFF1E1E1E),
                      textColor: Colors.white70,
                      onPressed: () {},
                    ),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Already have an account? Login",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  },
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
