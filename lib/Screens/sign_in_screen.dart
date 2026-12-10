import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:real_estate_application/auth_service.dart'; // NEW
import 'package:real_estate_application/Screens/login_in_screen.dart';
import 'home_screen.dart'; // NEW (change the path if your file is elsewhere)

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final emailController = TextEditingController();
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

  // NEW: Google sign in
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
        MaterialPageRoute(builder: (_) => const HomeScreen()),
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

  // Login Function
  Future<void> loginUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text; // do not trim passwords

    if (email.isEmpty || password.isEmpty) {
      showMessage("Please enter email and password");
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      if (!mounted) return;

      showMessage("Welcome ${userCredential.user?.email ?? ''}");

      // NEW: go to Home and clear old screens
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      showMessage(e.message ?? "Login failed");
    } catch (e) {
      showMessage("Error: $e");
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // Forgot Password Function
  Future<void> forgotPassword() async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      showMessage("Please enter your email first");
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      showMessage("Password reset email sent successfully");
    } on FirebaseAuthException catch (e) {
      showMessage(e.message ?? "Password reset failed");
    } catch (e) {
      showMessage("Error: $e");
    }
  }

  @override
  void dispose() {
    emailController.dispose();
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
            width: double.infinity,
            child: Stack(
              children: [
                Positioned(
                  top: height * 0.02,
                  child: Container(
                    height: height * 0.15,
                    width: width * 1,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("images/sign-in.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: height * 0.2,
                  left: width * 0.04,
                  child: Text.rich(
                    TextSpan(
                      text: "Let's  ",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight(700),
                      ),
                      children: [
                        TextSpan(
                          text: "Sing In",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight(800),
                            color: const Color.fromARGB(255, 29, 110, 71),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: height * 0.26,
                  left: width * 0.04,
                  child: Text("Sign In to get your personal space."),
                ),

                // Email Field
                Positioned(
                  top: height * 0.4,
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
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Enter Email"),
                        prefixIcon: Icon(Icons.mail),
                        contentPadding: EdgeInsets.symmetric(vertical: 18),
                      ),
                    ),
                  ),
                ),

                // Password Field
                Positioned(
                  top: height * 0.5,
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
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Enter Password"),
                        prefixIcon: Icon(Icons.password),
                        contentPadding: EdgeInsets.symmetric(vertical: 18),
                      ),
                    ),
                  ),
                ),

                // Forgot Password and Show Password
                Positioned(
                  top: height * 0.58,
                  left: width * 0.04,
                  child: SizedBox(
                    width: width * 0.9,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: forgotPassword,
                          child: Text("Forgot Password"),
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

                // Login Button
                Positioned(
                  top: height * 0.7,
                  left: width * 0.33,
                  child: GestureDetector(
                    onTap: (isLoading || googleLoading) ? null : loginUser,
                    child: Container(
                      height: height * 0.07,
                      width: width * 0.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: const Color.fromARGB(255, 172, 141, 32),
                      ),
                      child: Center(
                        child: isLoading
                            ? CircularProgressIndicator(color: Colors.white)
                            : Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                  fontWeight: FontWeight(550),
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

                // Register Navigation
                Positioned(
                  top: height * 0.93,
                  left: width * 0.18,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginInScreen(),
                        ),
                      );
                    },
                    child: Text.rich(
                      TextSpan(
                        text: "Do not have any account? ",
                        style: TextStyle(fontSize: 15),
                        children: [
                          TextSpan(
                            text: "Register",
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