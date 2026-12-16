import 'package:flutter/material.dart';

class TermsAndServicesScreen extends StatelessWidget {
  const TermsAndServicesScreen({super.key});

  // Heading text
  Widget heading(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 14, bottom: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight(700),
          color: const Color.fromARGB(255, 29, 110, 71),
        ),
      ),
    );
  }

  // Normal paragraph text
  Widget body(String text) {
    return Text(text, style: TextStyle(fontSize: 15, height: 1.4));
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height - media.padding.bottom;
    final width = media.size.width;

    return Scaffold(
      body: Stack(
        children: [
          // Back button
          Positioned(
            top: height * 0.05,
            left: width * 0.02,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
            ),
          ),

          // Title
          Positioned(
            top: height * 0.12,
            left: width * 0.04,
            child: Text.rich(
              TextSpan(
                text: "Terms and  ",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight(700)),
                children: [
                  TextSpan(
                    text: "Services",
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

          // Sub title
          Positioned(
            top: height * 0.18,
            left: width * 0.04,
            child: Text("Please read these terms carefully."),
          ),

          // Scrollable terms
          Positioned(
            top: height * 0.23,
            left: width * 0.04,
            child: SizedBox(
              height: height * 0.6,
              width: width * 0.92,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heading("1. Acceptance of Terms"),
                    body(
                      "By creating an account or using this app, you agree to these terms.",
                    ),

                    heading("2. User Accounts"),
                    body(
                      "You must give correct information and keep your password safe. You are responsible for everything done with your account.",
                    ),

                    heading("3. Commission rate on every sale"),
                    body("After selling any kind of property user have to gave 1% of total ammount"),

                    heading("4. commission on rental property"),
                    body("After giving any property on rent user have to gave 5% of rent only one time"),

                    heading("5. Property Listings"),
                    body(
                      "Listings must be true and accurate, including price, location and photos. False or misleading listings can be removed.",
                    ),

                    heading("6. Buying and Renting"),
                    body(
                      "This app only connects buyers, sellers and renters. Always check documents and ownership yourself before any payment.",
                    ),

                    heading("7. Not Allowed"),
                    body(
                      "Do not post fake listings, pretend to be someone else, or bother other users.",
                    ),

                    heading("8. Privacy"),
                    body(
                      "We save your name and email only to run your account. We do not sell your information.",
                    ),

                    heading("9. Account Removal"),
                    body(
                      "We can delete accounts that break these rules. You can stop using the app at any time.",
                    ),

                    heading("10. Changes"),
                    body(
                      "We may update these terms. If you keep using the app, you accept the new terms.",
                    ),
                  ],
                ),
              ),
            ),
          ),

          // I Agree button
          Positioned(
            top: height * 0.87,
            left: width * 0.25,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: height * 0.07,
                width: width * 0.5,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: const Color.fromARGB(255, 172, 141, 32),
                ),
                child: Center(
                  child: Text(
                    "I Agree",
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
        ],
      ),
    );
  }
}
