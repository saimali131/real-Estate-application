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
    // final height = MediaQuery.of(context).size.height;
    // final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: height * 0.115,
            left: width * 0.07,
            child: Container(
              height: height * 0.17,
              width: width * 0.42,
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(25),
                image: DecorationImage(
                  image: AssetImage("images/imgS5.jpg"),
                  fit: BoxFit.fill,
                ),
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
                color: Colors.amber,
                borderRadius: BorderRadius.circular(25),
                image: DecorationImage(
                  image: AssetImage("images/imgS6.jpg"),
                  fit: BoxFit.fill,
                ),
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
                color: Colors.amber,
                borderRadius: BorderRadius.circular(25),
                image: DecorationImage(
                  image: AssetImage("images/imgS7.jpg"),
                  fit: BoxFit.fill,
                ),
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
                color: Colors.amber,
                borderRadius: BorderRadius.circular(25),
                image: DecorationImage(
                  image: AssetImage("images/imgS8.jpg"),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          Positioned(
            top: height * 0.65,
            left: width * 0.18,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignInScreen()),
                );
              },
              child: Container(
                height: height * 0.07,
                width: width * 0.6,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: const Color.fromARGB(255, 172, 141, 32),
                ),
                child: Center(
                  child: Text(
                    "Continue With Email",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight(350),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: height * 0.52,
            left: width * 0.1,
            child: Text.rich(
              TextSpan(
                text: "Ready to  ",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight(700)),
                children: [
                  TextSpan(
                    text: "Explore?",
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
            top: height * 0.90,
            left: width * 0.20,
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
    );
  }
}
