import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:wellness_app/core/config/routes/route_name.dart';
import 'package:wellness_app/features/theme/theme_provider.dart';
import '../../../../common/widget/social_auth_button.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../core/services/firestore_service.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _isLoading = false;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  /// Authenticates the user either via Google Sign-In or Email/Password.
  ///
  /// This function supports two modes of authentication:
  /// - **Google Sign-In**: Triggered when [isGoogleSignIn] is `true`.
  /// - **Email & Password Sign-In**: Triggered when [isGoogleSignIn] is `false`.
  ///
  /// The authentication process follows these steps:
  /// 1. Determines the login method based on [isGoogleSignIn].
  /// 2. Validates and submits the form in case of Email & Password login.
  /// 3. Uses [AuthService] to authenticate the user.
  /// 4. Retrieves the user data from Firestore using [FireStoreService] based on the authenticated email.
  /// 5. Verifies if the user exists in Firestore.
  ///    - If not found, shows an error message: "User has not been created yet!".
  /// 6. Checks the `userRole` from Firestore data to determine navigation:
  ///    - Navigates to the content preference screen for customers.
  ///    - Navigates to the admin dashboard for admins.
  /// 7. Displays a success snackbar based on user type.
  ///
  /// If authentication fails at any point (e.g., invalid credentials or null email),
  /// a failure snackbar is displayed.
  ///
  /// Parameters:
  /// - [isGoogleSignIn]: A `bool` indicating whether to sign in with Google. Defaults to `false`.
  ///
  /// Example:
  /// ```dart
  /// _signIn(isGoogleSignIn: true); // For Google login
  /// _signIn(); // For Email & Password login
  /// ```
  void _signIn({bool isGoogleSignIn = false}) async {
    setState(() {
      _isLoading = true;
    });
    User? currentUser;

    /// step 1: check user tried to login from google or using email and password
    if (isGoogleSignIn) {
      /// if user tried to login with google
      UserCredential? userCredential = await AuthService().signInWithGoogle();
      currentUser = userCredential?.user;
    } else {
      /// if user tried to login using email and password
      if (_formKey.currentState?.validate() ?? false) {
        _formKey.currentState!.save();
        currentUser = await AuthService().loginWithEmailAndPassword(
          email: _emailController.text,
          password: _passwordController.text,
        );
      }
    }

    /// check current user has its valid email or not
    /// if not display message as invalid credentials or failed to login
    if (currentUser?.email != null) {
      Map<String, dynamic> userData = await FireStoreService().getUserByEmail(
        email: currentUser!.email!,
      );

      if (userData.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('User has not been created yet!')),
        );
        return;
      }

      bool isCustomer =
          userData.containsKey('userRole') &&
          userData['userRole'] == 'customer';

      /// update fcm token of current device based on user //Test1234! // test8@test8.com
      await FireStoreService().updateCurrentUserFCMToken(currentUser.email!);

      Navigator.of(context).pushNamed(
        isCustomer
            ? RouteName.contentPreferenceScreenRoute
            : RouteName.adminDashboardScreenRoute,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${isCustomer ? 'User' : 'Admin'} login successfully !',
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to login')));
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 16,
                  children: [
                    const Text(
                      'Welcome back!',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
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
                        const Spacer(),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            "Forgot Password?",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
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
                            backgroundColor: const Color(0xFF1E1E1E),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () => _signIn(),
                          child: const Text(
                            "Login",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      const Center(child: Text("Or")),

                      SocialAuthButton(
                        icon: FontAwesomeIcons.google,
                        label: "Google",
                        bgColor: Color(0xFF1E1E1E),
                        textColor: Colors.white70,
                        onPressed: () => _signIn(isGoogleSignIn: true),
                      ),

                      Center(
                        child: TextButton(
                          onPressed: () {
                            Navigator.of(
                              context,
                            ).pushNamed(RouteName.signUpScreenRoute);
                          },
                          child: const Text(
                            "Don't have an account? Create an account",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),


                      Center(
                        child: TextButton(
                          onPressed: () {
                            //context.read<ThemeProvider>().toggleTheme();
                            Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
                          },
                          child: const Text(
                            "Toggle Theme",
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
      ),
    );
  }
}
