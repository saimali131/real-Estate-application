import 'package:flutter/material.dart';
import 'package:real_estate_application/Screens/login_in_screen.dart';
import 'package:real_estate_application/Screens/sign_in_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height - media.padding.bottom;
    final width = media.size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9F7),
      body: Stack(
        children: [
            
          Positioned(
            top: -height * 0.08,
            right: -width * 0.25,
            child: Container(
              height: height * 0.25,
              width: width * 0.7,
              decoration: BoxDecoration(
                color: const Color(0xFFE5EDE7),
                shape: BoxShape.circle,
              ),
            ),
          ),

            
          Positioned(
            top: height * 0.115,
            left: width * 0.07,
            child: Container(
              height: height * 0.17,
              width: width * 0.42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                image: const DecorationImage(
                  image: AssetImage("images/imgS5.jpg"),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
            ),
          ),

            
          Positioned(
            top: height * 0.115,
            left: width * 0.52,
            child: Container(
              height: height * 0.17,
              width: width * 0.42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                image: const DecorationImage(
                  image: AssetImage("images/imgS6.jpg"),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
            ),
          ),

            
          Positioned(
            top: height * 0.3,
            left: width * 0.07,
            child: Container(
              height: height * 0.17,
              width: width * 0.42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                image: const DecorationImage(
                  image: AssetImage("images/imgS7.jpg"),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
            ),
          ),

            
          Positioned(
            top: height * 0.3,
            left: width * 0.52,
            child: Container(
              height: height * 0.17,
              width: width * 0.42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                image: const DecorationImage(
                  image: AssetImage("images/imgS8.jpg"),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
            ),
          ),

            
          Positioned(
            top: height * 0.52,
            left: width * 0.1,
            child: Text.rich(
              TextSpan(
                text: "Ready to ",
                style: const TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF252A26),
                ),
                children: [
                  TextSpan(
                    text: "Explore?",
                    style: const TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1D6E47),
                    ),
                  ),
                ],
              ),
            ),
          ),

            
          Positioned(
            top: height * 0.57,
            left: width * 0.1,
            right: width * 0.1,
            child: const Text(
              "Find your perfect place to live and make it your own.",
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
                height: 1.5,
              ),
            ),
          ),

            
          Positioned(
            top: height * 0.65,
            left: width * 0.1,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignInScreen()),
                );
              },
              child: Container(
                height: height * 0.07,
                width: width * 0.8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF267A50), Color(0xFF155B3A)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1D6E47).withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.email_outlined, color: Colors.white, size: 22),
                    SizedBox(width: 12),
                    Text(
                      "Continue With Email",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

            
          Positioned(
            top: height * 0.90,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginInScreen()),
                  );
                },
                child: Text.rich(
                  TextSpan(
                    text: "Do not have any account? ",
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                    children: [
                      TextSpan(
                        text: "Register",
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1D6E47),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
