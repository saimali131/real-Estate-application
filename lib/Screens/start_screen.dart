import 'package:flutter/material.dart';
import 'package:real_estate_application/Screens/start_screen2.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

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
          Container(
            height: height * 1,
            width: width * 1,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/imgS1.png"),
                fit: BoxFit.fitHeight,
              ),
            ),
          ),
          Positioned(
            top: height * 0.75,
            left: width * 0.23,

            child: Material(
              color: Colors.amberAccent,
              borderRadius: BorderRadius.circular(20),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => StartScreen2()),
                  );
                },
                child: SizedBox(
                  height: height * 0.08,
                  width: width * 0.53,
                  child: Center(
                    child: Text(
                      "Let's Start",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight(1000),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: height * 0.9,
            left: width * 0.38,
            child: Text(
              "Made with love",
              style: TextStyle(color: const Color.fromARGB(255, 237, 214, 214)),
            ),
          ),
          Positioned(
            top: height * 0.92,
            left: width * 0.47,
            child: Text(
              "V.0.2",
              style: TextStyle(color: const Color.fromARGB(255, 237, 214, 214)),
            ),
          ),
        ],
      ),
    );
  }
}
