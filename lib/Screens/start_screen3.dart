
import 'package:flutter/material.dart';
import 'package:real_estate_application/Screens/explore_screen.dart';
import 'package:real_estate_application/Screens/start_Screen4.dart';

class StartScreen3 extends StatelessWidget {
  const StartScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height - media.padding.bottom;
    final width = media.size.width;

    const green = Color(0xFF268457);
    const dark = Color(0xFF202820);
    const orange = Color(0xFFFF8244);

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAF7),
      body: Stack(
        children: [

          // Top Icon
          Positioned(
            top: height * 0.065,
            left: width * 0.07,
            child: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFFFEEE5),
                borderRadius: BorderRadius.circular(17),
                boxShadow: [
                  BoxShadow(
                    color: orange.withOpacity(0.10),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Icon(
                Icons.villa_rounded,
                size: 30,
                color: orange,
              ),
            ),
          ),

          // Skip Button
          Positioned(
            top: height * 0.075,
            right: width * 0.07,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExploreScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5F3E9),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: green.withOpacity(0.12),
                  ),
                ),
                child: const Row(
                  children: [
                    Text(
                      "Skip",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: green,
                      ),
                    ),
                    SizedBox(width: 5),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 12,
                      color: green,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Main Heading
          Positioned(
            top: height * 0.16,
            left: width * 0.07,
            right: width * 0.04,
            child: const Text(
              "Fast sell your property",
              style: TextStyle(
                fontSize: 28,
                letterSpacing: -0.7,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
          ),

          // Second Heading
          Positioned(
            top: height * 0.205,
            left: width * 0.07,
            child: RichText(
              text: const TextSpan(
                text: "in just ",
                style: TextStyle(
                  fontSize: 28,
                  letterSpacing: -0.7,
                  fontWeight: FontWeight.w800,
                  color: dark,
                ),
                children: [
                  TextSpan(
                    text: "One click",
                    style: TextStyle(
                      color: green,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Description
          Positioned(
            top: height * 0.275,
            left: width * 0.07,
            right: width * 0.05,
            child: const Text(
              "Sell your property quickly and easily.\nFind the right buyer with just one click.",
              style: TextStyle(
                fontSize: 14,
                height: 1.7,
                color: Color(0xFF777D77),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // Main Image
          Positioned(
            top: height * 0.39,
            left: 0,
            child: Container(
              height: height * 0.61,
              width: width,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(48),
                  topRight: Radius.circular(48),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.13),
                    blurRadius: 25,
                    offset: const Offset(0, -5),
                  ),
                ],
                image: const DecorationImage(
                  image: AssetImage("images/imgS3.jpg"),
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),
          ),

          // Image Gradient
          Positioned(
            top: height * 0.39,
            left: 0,
            child: Container(
              height: height * 0.61,
              width: width,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(48),
                  topRight: Radius.circular(48),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Color(0x22000000),
                    Color(0x99000000),
                  ],
                  stops: [0.0, 0.55, 1.0],
                ),
              ),
            ),
          ),

          // Floating Selling Card
          Positioned(
            top: height * 0.445,
            right: width * 0.07,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 13,
                vertical: 11,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.93),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 20,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 37,
                    width: 37,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5F3E9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.sell_rounded,
                      color: green,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Sell your property",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: dark,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        "Quick & hassle-free",
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF858B85),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom Tagline
          Positioned(
            bottom: height * 0.145,
            left: width * 0.08,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Sell with confidence",
                  style: TextStyle(
                    fontSize: 23,
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Your property, the right buyer.",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Back Button
          Positioned(
            bottom: height * 0.045,
            left: width * 0.07,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: 58,
                width: 58,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFFE5E9E5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.arrow_back_rounded,
                  color: dark,
                  size: 24,
                ),
              ),
            ),
          ),

          // Next Button
          Positioned(
            bottom: height * 0.045,
            right: width * 0.07,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => StartScreen4(),
                  ),
                );
              },
              child: Container(
                height: 58,
                width: width * 0.58,
                decoration: BoxDecoration(
                  color: green,
                  borderRadius: BorderRadius.circular(19),
                  boxShadow: [
                    BoxShadow(
                      color: green.withOpacity(0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Next",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 12),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 22,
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
