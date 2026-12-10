import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height - media.padding.bottom;
    final width = media.size.width;

    final uid = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: height * 0.17,
            left: width * 0.04,
            child: uid == null
                ? const SizedBox.shrink()
                : FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                    future: FirebaseFirestore.instance
                        .collection('users')
                        .doc(uid)
                        .get(),
                    builder: (context, snapshot) {
                      final name = snapshot.data?.data()?['name'] ?? '';
                      return Text.rich(
                        TextSpan(
                          text: "Hello, $name\n",
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                          ),
                          children: const [
                            TextSpan(
                              text: "Let's start exploring",
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: Color.fromARGB(255, 29, 110, 71),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          Positioned(
            top: height * 0.05,
            left: width * 0.03,
            child: Container(
              height: height * 0.05,
              width: width * 0.47,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.location_on,
                    color: const Color.fromARGB(255, 96, 112, 97),
                  ),
                  Text(
                    "  Bahwalpur, PAK..",
                    style: TextStyle(
                      fontWeight: FontWeight(500),
                      color: const Color.fromARGB(255, 96, 112, 97),
                    ),
                  ),
                  Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
          Positioned(
            top: height * 0.05,
            left: width * 0.72,
            child: Container(
              height: height * 0.05,
              width: width * 0.1,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.orangeAccent),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.notifications),
            ),
          ),
          Positioned(
            top: height * 0.05,
            left: width * 0.85,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                height: height * 0.05,
                width: width * 0.1,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(Icons.person),
              ),
            ),
          ),
          Positioned(
            top: height * 0.33,
            left: width * 0.09,
            child: Container(
              height: height * 0.05,
              width: width * 0.8,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: height * 0.01),
                    child: Icon(Icons.search),
                  ),
                  Text(
                    " Search houses, appartments etc..",
                    style: TextStyle(
                      fontWeight: FontWeight(300),
                      color: const Color.fromARGB(255, 96, 112, 97),
                    ),
                  ),
                  Icon(Icons.mic),
                ],
              ),
            ),
          ),
          Positioned(
            top: height * 0.45,
            left: width * 0.08,
            child: Container(
              height: height * 0.06,
              width: width * 0.18,
              decoration: BoxDecoration(
                color: Colors.blueGrey,
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  "ALL",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight(500),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: height * 0.45,
            left: width * 0.3,
            child: Container(
              height: height * 0.06,
              width: width * 0.18,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  "Houses",
                  style: TextStyle(fontWeight: FontWeight(500)),
                ),
              ),
            ),
          ),
          Positioned(
            top: height * 0.45,
            left: width * 0.522,
            child: Container(
              height: height * 0.06,
              width: width * 0.18,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  "Apparts",
                  style: TextStyle(fontWeight: FontWeight(500)),
                ),
              ),
            ),
          ),
          Positioned(
            top: height * 0.45,
            left: width * 0.75,
            child: Container(
              height: height * 0.06,
              width: width * 0.18,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  "Villas",
                  style: TextStyle(fontWeight: FontWeight(500)),
                ),
              ),
            ),
          ),
         
        ],
      ),
    );
  }
}
