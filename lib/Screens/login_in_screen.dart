import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:real_estate_application/Screens/bottom_nav_bar.dart';
import 'package:real_estate_application/auth_service.dart'; // NEW
import 'package:real_estate_application/Screens/sign_in_screen.dart';
import 'package:real_estate_application/Screens/terms_services.dart';

class LoginInScreen extends StatefulWidget {
  const LoginInScreen({super.key});

  @override
  State<LoginInScreen> createState() => _LoginInScreenState();
}

class _LoginInScreenState extends State<LoginInScreen> {
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthService _authService = AuthService(); // NEW

  bool showPassword = false;
  bool isLoading = false;
  bool googleLoading = false; // NEW

  void showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // NEW: Google sign up / sign in
  Future<void> handleGoogleSignIn() async {
    if (googleLoading || isLoading) return;

    setState(() {
      googleLoading = true;
    });

    final result = await _authService.signInWithGoogle();

    if (!mounted) return;
    setState(() {
      googleLoading = false;
    });

    if (result != null) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => BottomNavBarScreen()),
        (route) => false,
      );
    } else {
      showMessage(
        _authService.lastError.isEmpty
            ? "Google sign in failed"
            : _authService.lastError,
      );
    }
  }

  Future<void> registerUser() async {
    final email = emailController.text.trim();
    final name = nameController.text.trim();
    final password = passwordController.text; // do not trim passwords

    if (email.isEmpty || name.isEmpty || password.isEmpty) {
      showMessage("Please fill all fields");
      return;
    }

    if (password.length < 6) {
      showMessage("Password must be at least 6 characters");
      return;
    }

    setState(() {
      isLoading = true;
    });

    User? createdUser;

    try {
      // Create account in Firebase Authentication
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      createdUser = userCredential.user;
      final uid = createdUser!.uid;

      // Save user information in Firestore (doc id = uid)
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'uid': uid,
        'name': name,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      showMessage("Account created successfully!");

      // User stays logged in -> go straight to Home and clear old screens
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => BottomNavBarScreen()),
        (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      showMessage(e.message ?? "Registration failed");
    } catch (e) {
      // Firestore write failed: remove the half-created Auth account
      // so the user can try registering again.
      try {
        await createdUser?.delete();
      } catch (_) {}
      showMessage("Error: $e");
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height - media.padding.bottom;
    final width = media.size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: SizedBox(
            height: height,
            width: width,
            child: Stack(
              children: [
                Positioned(
                  top: height * 0.2,
                  left: width * 0.04,
                  child: const Text.rich(
                    TextSpan(
                      text: "Create your ",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                      ),
                      children: [
                        TextSpan(
                          text: "Account",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: Color.fromARGB(255, 29, 110, 71),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: height * 0.26,
                  left: width * 0.04,
                  child: const Text("Sign In to get your personal space."),
                ),

                // Email Field
                Positioned(
                  top: height * 0.35,
                  left: width * 0.04,
                  child: Container(
                    height: height * 0.07,
                    width: width * 0.9,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Enter Email"),
                        prefixIcon: Icon(Icons.mail),
                        contentPadding: EdgeInsets.symmetric(vertical: 18),
                      ),
                    ),
                  ),
                ),

                // Name Field
                Positioned(
                  top: height * 0.45,
                  left: width * 0.04,
                  child: Container(
                    height: height * 0.07,
                    width: width * 0.9,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Enter Name"),
                        prefixIcon: Icon(Icons.person_2_outlined),
                        contentPadding: EdgeInsets.symmetric(vertical: 18),
                      ),
                    ),
                  ),
                ),

                // Password Field
                Positioned(
                  top: height * 0.55,
                  left: width * 0.04,
                  child: Container(
                    height: height * 0.07,
                    width: width * 0.9,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextFormField(
                      controller: passwordController,
                      obscureText: !showPassword,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Enter Password"),
                        prefixIcon: Icon(Icons.password),
                        contentPadding: EdgeInsets.symmetric(vertical: 18),
                      ),
                    ),
                  ),
                ),

                // Terms and Password Visibility
                Positioned(
                  top: height * 0.63,
                  left: width * 0.04,
                  child: SizedBox(
                    width: width * 0.9,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TermsAndServicesScreen(),
                              ),
                            );
                          },
                          child: Text("Terms and services"),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              showPassword = !showPassword;
                            });
                          },
                          child: Text(
                            showPassword ? "Hide Password" : "Show Password",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Register Button
                Positioned(
                  top: height * 0.7,
                  left: width * 0.33,
                  child: GestureDetector(
                    onTap: (isLoading || googleLoading) ? null : registerUser,
                    child: Container(
                      height: height * 0.07,
                      width: width * 0.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: const Color.fromARGB(255, 172, 141, 32),
                      ),
                      child: Center(
                        child: isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                "Register",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),

                // Google Button (CHANGED: now calls handleGoogleSignIn)
                Positioned(
                  top: height * 0.7,
                  left: width * 0.1,
                  child: GestureDetector(
                    onTap: (isLoading || googleLoading)
                        ? null
                        : handleGoogleSignIn,
                    child: Container(
                      height: height * 0.07,
                      width: width * 0.15,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        image: const DecorationImage(
                          image: AssetImage("images/imgGoogle.jpg"),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: googleLoading
                          ? const Center(
                              child: SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                ),
                              ),
                            )
                          : null,
                    ),
                  ),
                ),

                Positioned(
                  top: height * 0.93,
                  left: width * 0.20,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignInScreen()),
                      );
                    },
                    child: Text.rich(
                      TextSpan(
                        text: "Do you have  account? ",
                        style: TextStyle(fontSize: 15),
                        children: [
                          TextSpan(
                            text: "Sign in",
                            style: TextStyle(
                              fontSize: 15,
                              color: const Color.fromARGB(255, 89, 70, 207),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
