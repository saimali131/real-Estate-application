import 'package:flutter/material.dart';
import 'package:real_estate_application/Screens/explore_screen.dart';

class StartScreen4 extends StatelessWidget {
  const StartScreen4({super.key});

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
            top: height * 0.07,
            left: width * 0.07,
            child: Icon(
              Icons.villa_rounded,
              size: 35,
              color: const Color.fromARGB(255, 255, 130, 68),
            ),
          ),
          Positioned(
            top: height * 0.07,
            left: width * 0.78,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ExploreScreen()),
                );
              },
              child: Container(
                height: height * 0.035,
                width: width * 0.166,
                decoration: BoxDecoration(
                  color: Colors.greenAccent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text("Skip", style: TextStyle(fontSize: 14)),
                ),
              ),
            ),
          ),
          Positioned(
            top: height * 0.2,
            left: width * 0.04,
            child: Text(
              "your future house",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight(700)),
            ),
          ),
          Positioned(
            top: height * 0.16,
            left: width * 0.04,
            child: Text.rich(
              TextSpan(
                text: "Find ",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight(700)),
                children: [
                  TextSpan(
                    text: "Perfect Choise ",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight(700),
                      color: const Color.fromARGB(255, 38, 132, 87),
                    ),
                  ),
                  TextSpan(
                    text: "for",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight(700)),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: height * 0.28,
            left: width * 0.04,
            child: Text("You can live and Enjoy on "),
          ),
          Positioned(
            top: height * 0.3,
            left: width * 0.04,
            child: Text("Your own place"),
          ),
          Positioned(
            top: height * 0.4,
            left: width * 0,
            child: Container(
              height: height * 0.6,
              width: width * 1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(65),
                  topRight: Radius.circular(65),
                ),
                image: DecorationImage(
                  image: AssetImage("images/imgS4.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // Positioned(
          //   top: height * 0.37,
          //   left: width * 0,
          //   child: Container(
          //     height: height * 0.1,
          //     width: width * 1,
          //     decoration: BoxDecoration(
          //       color: Colors.white,
          //       borderRadius: BorderRadius.only(
          //         bottomRight: Radius.circular(65),
          //         bottomLeft: Radius.circular(65),
          //       ),
          //     ),
          //   ),
          // ),
          Positioned(
            top: height * 0.88,
            left: width * 0.3,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ExploreScreen()),
                );
              },
              child: Container(
                height: height * 0.07,
                width: width * 0.4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: const Color.fromARGB(255, 172, 141, 32),
                ),
                child: Center(
                  child: Text(
                    "Next",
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
          Positioned(
            top: height * 0.88,
            left: width * 0.04,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: height * 0.07,
                width: width * 0.15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  color: Colors.white,
                ),
                child: Center(child: Icon(Icons.arrow_back, size: 25)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
