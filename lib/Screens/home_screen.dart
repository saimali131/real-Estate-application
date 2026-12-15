// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final media = MediaQuery.of(context);
//     final height = media.size.height;
//     final width = media.size.width;

//     final uid = FirebaseAuth.instance.currentUser?.uid;
//     final List<Map<String, dynamic>> Cards = [
//       {
//         'image': 'images/imgS6.jpg',
//         'title': 'Sky Apartment',
//         'subtitle': 'Bahawalpur',
//         'price': '\$290/month',
//         'icon': Icons.location_on,
//       },
//       {
//         'image': 'images/imgS7.jpg',
//         'title': 'Sky Apartment',
//         'subtitle': 'Bahawalpur',
//         'price': '\$290/month',
//         'icon': Icons.location_on,
//       },
//       {
//         'image': 'images/imgS8.jpg',
//         'title': 'Sky Apartment',
//         'subtitle': 'Bahawalpur',
//         'price': '\$290/month',
//         'icon': Icons.location_on,
//       },
//     ];
//     final List<Map<String, dynamic>> undercards = [
//       {
//         'image': 'images/imgS3.jpg',
//         'title': 'Sky Apartment',
//         'subtitle': 'Bahawalpur',
//         'price': '\$540/month',
//         'icon': Icons.location_on,
//         'rating': '⭐ 4.7',
//       },
//       {
//         'image': 'images/imgS4.jpg',
//         'title': 'Sky Apartment',
//         'subtitle': 'Bahawalpur',
//         'price': '\190/month',
//         'icon': Icons.location_on,
//         'rating': '⭐ 4.5',
//       },
//       {
//         'image': 'images/imgS5.jpg',
//         'title': 'Sky Apartment',
//         'subtitle': 'Bahawalpur',
//         'price': '\$320/month',
//         'icon': Icons.location_on,
//         'rating': '⭐ 3.9',
//       },
//     ];
//     return Scaffold(
//       body: Stack(
//         children: [
//           Positioned(
//             top: height * 0.13,
//             left: width * 0.04,
//             child: uid == null
//                 ? const SizedBox.shrink()
//                 : FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
//                     future: FirebaseFirestore.instance
//                         .collection('users')
//                         .doc(uid)
//                         .get(),
//                     builder: (context, snapshot) {
//                       final name = snapshot.data?.data()?['name'] ?? '';
//                       return Text.rich(
//                         TextSpan(
//                           text: "Hello, $name\n",
//                           style: const TextStyle(
//                             fontSize: 26,
//                             fontWeight: FontWeight.w700,
//                           ),
//                           children: const [
//                             TextSpan(
//                               text: "Let's start exploring",
//                               style: TextStyle(
//                                 fontSize: 26,
//                                 fontWeight: FontWeight.w800,
//                                 color: Color.fromARGB(255, 29, 110, 71),
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//           ),
//           Positioned(
//             top: height * 0.05,
//             left: width * 0.03,
//             child: Container(
//               height: height * 0.05,
//               width: width * 0.47,
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Row(
//                 children: [
//                   Icon(
//                     Icons.location_on,
//                     color: const Color.fromARGB(255, 96, 112, 97),
//                   ),
//                   SizedBox(
//                     width: width * 0.28, // media query
//                     child: Text(
//                       "  Bahwalpur, PAK..",
//                       maxLines: 1, // naya
//                       overflow: TextOverflow.ellipsis, // naya
//                       style: TextStyle(
//                         fontSize: width * 0.035, // naya
//                         fontWeight: FontWeight(500),
//                         color: const Color.fromARGB(255, 96, 112, 97),
//                       ),
//                     ),
//                   ),
//                   Icon(Icons.arrow_drop_down),
//                 ],
//               ),
//             ),
//           ),
//           Positioned(
//             top: height * 0.05,
//             left: width * 0.72,
//             child: Container(
//               height: height * 0.05,
//               width: width * 0.1,
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.orangeAccent),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Icon(Icons.notifications),
//             ),
//           ),
//           Positioned(
//             top: height * 0.05,
//             left: width * 0.85,
//             child: GestureDetector(
//               onTap: () {},
//               child: Container(
//                 height: height * 0.05,
//                 width: width * 0.1,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.black),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Icon(Icons.person),
//               ),
//             ),
//           ),
//           Positioned(
//             top: height * 0.255,
//             left: width * 0.09,
//             child: Container(
//               height: height * 0.05,
//               width: width * 0.8,
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsetsGeometry.only(left: height * 0.01),
//                     child: Icon(Icons.search),
//                   ),
//                   SizedBox(
//                     width: width * 0.5, // media query
//                     child: Text(
//                       " Search houses, appartments etc..",
//                       maxLines: 1, // naya
//                       overflow: TextOverflow.ellipsis, // naya
//                       style: TextStyle(
//                         fontSize: width * 0.035, // naya
//                         fontWeight: FontWeight(300),
//                         color: const Color.fromARGB(255, 96, 112, 97),
//                       ),
//                     ),
//                   ),
//                   Spacer(),
//                   Icon(Icons.mic),
//                 ],
//               ),
//             ),
//           ),
//           Positioned(
//             top: height * 0.32,
//             left: width * 0.08,
//             child: Container(
//               height: height * 0.06,
//               width: width * 0.18,
//               decoration: BoxDecoration(
//                 color: Colors.blueGrey,
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Center(
//                 child: Text(
//                   "ALL",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight(500),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             top: height * 0.32,
//             left: width * 0.3,
//             child: Container(
//               height: height * 0.06,
//               width: width * 0.18,
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Center(
//                 child: Text(
//                   "Houses",
//                   style: TextStyle(fontWeight: FontWeight(500)),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             top: height * 0.32,
//             left: width * 0.522,
//             child: Container(
//               height: height * 0.06,
//               width: width * 0.18,
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Center(
//                 child: Text(
//                   "Apparts",
//                   style: TextStyle(fontWeight: FontWeight(500)),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             top: height * 0.32,
//             left: width * 0.75,
//             child: Container(
//               height: height * 0.06,
//               width: width * 0.18,
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Center(
//                 child: Text(
//                   "Villas",
//                   style: TextStyle(fontWeight: FontWeight(500)),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             top: height * 0.42, // badla: pehle 0.3 tha
//             left: 0,
//             right: 0,
//             height: height * 0.25, // badla: bottom: 0 hata kar height di
//             child: PageView.builder(
//               controller: PageController(viewportFraction: 0.85),
//               scrollDirection: Axis.horizontal,
//               itemCount: Cards.length,
//               itemBuilder: (context, i) {
//                 final Card = Cards[i];
//                 return Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(30),
//                       topRight: Radius.circular(30),
//                       bottomRight: Radius.circular(30),
//                     ),
//                   ),
//                   margin: EdgeInsets.symmetric(horizontal: width * 0.02),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(28),
//                       topRight: Radius.circular(28),
//                       bottomRight: Radius.circular(28),
//                     ),
//                     child: Stack(
//                       fit: StackFit.expand, // naya
//                       children: [
//                         // image (Positioned hata diya)
//                         Image.asset(Card['image'] as String, fit: BoxFit.cover),
//                         // halki dark layer taake text nazar aaye
//                         Container(color: Colors.black.withOpacity(0.3)),
//                         // favorite icon
//                         Positioned(
//                           top: height * 0.015,
//                           right: width * 0.03,
//                           child: CircleAvatar(
//                             radius: width * 0.04,
//                             backgroundColor: Colors.white,
//                             child: Icon(
//                               Icons.favorite_border,
//                               size: width * 0.045,
//                               color: Colors.red,
//                             ),
//                           ),
//                         ),
//                         // title + location icon + subtitle
//                         Positioned(
//                           top: height * 0.02,
//                           left: width * 0.04,
//                           right: width * 0.14,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 Card['title'] as String,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: width * 0.055,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               Row(
//                                 children: [
//                                   Icon(
//                                     Card['icon'] as IconData,
//                                     color: Colors.white70,
//                                     size: width * 0.04,
//                                   ),
//                                   Expanded(
//                                     child: Text(
//                                       Card['subtitle'] as String,
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: TextStyle(
//                                         color: Colors.white70,
//                                         fontSize: width * 0.033,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         // price
//                         Positioned(
//                           bottom: height * 0.015,
//                           right: width * 0.04,
//                           child: Text(
//                             Card['price'] as String,
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: width * 0.045,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         // arrow button
//                         Positioned(
//                           bottom: 0,
//                           left: 0,
//                           child: Container(
//                             width: width * 0.18,
//                             height: height * 0.055,
//                             decoration: BoxDecoration(
//                               color: Color(0xFF1F4E6B),
//                               borderRadius: BorderRadius.only(
//                                 topRight: Radius.circular(24),
//                               ),
//                             ),
//                             child: Icon(
//                               Icons.arrow_forward,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           Positioned(
//             top: height * 0.44,
//             left: width * 0.1,
//             right: width * 0.1,
//             bottom: 0,
//             child: Row(
//               children: [
//                 Text(
//                   "Featured Estates",
//                   style: TextStyle(
//                     color: Colors.blueGrey,
//                     fontWeight: FontWeight(600),
//                   ),
//                 ),
//                 Spacer(),
//                 Text(
//                   "Show all",
//                   style: TextStyle(
//                     color: Colors.blueGrey,
//                     fontWeight: FontWeight(600),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Positioned(
//             top: height * 0.70, // badla: pehle 0.3 tha
//             left: 0,
//             right: 0,
//             height: height * 0.22, // badla: bottom: 0 hata kar height di
//             child: PageView.builder(
//               controller: PageController(viewportFraction: 0.7),
//               scrollDirection: Axis.horizontal,
//               itemCount: undercards.length,
//               itemBuilder: (context, i) {
//                 final Card = undercards[i];
//                 return Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: Colors.black,
//                       width: width * 0.002,
//                     ),
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                   margin: EdgeInsets.symmetric(horizontal: width * 0.02),
//                   child: ClipRRect(
//                     borderRadius: BorderRadiusGeometry.circular(30),

//                     child: Stack(
//                       children: [
//                         Positioned(
//                           top: 0,
//                           bottom: 0,
//                           left: 0,
//                           right: width * 0.35,
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(30),
//                             child: Image.asset(
//                               Card['image'] as String,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),

//                         Positioned(
//                           top: height * 0.015,
//                           left: width * 0.02,
//                           child: CircleAvatar(
//                             radius: width * 0.04,
//                             backgroundColor: const Color.fromARGB(
//                               255,
//                               146,
//                               205,
//                               129,
//                             ),
//                             child: Icon(
//                               Icons.favorite,
//                               size: width * 0.045,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                         // title + location icon + subtitle
//                         Positioned(
//                           top: height * 0.02,
//                           left: width * 0.33,
//                           right: width * 0.14,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 Card['title'] as String,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyle(
//                                   color: Colors.black,
//                                   fontSize: width * 0.055,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               Row(
//                                 children: [
//                                   Icon(
//                                     Card['icon'] as IconData,
//                                     color: Colors.black,
//                                     size: width * 0.04,
//                                   ),
//                                   Expanded(
//                                     child: Text(
//                                       Card['subtitle'] as String,
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: TextStyle(
//                                         color: Colors.black,
//                                         fontSize: width * 0.033,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         Positioned(
//                           top: height * 0.080,
//                           right: width * 0.2,
//                           child: Text(
//                             Card['rating'] as String,
//                             style: TextStyle(
//                               color: const Color.fromARGB(255, 70, 156, 62),
//                               fontSize: width * 0.045,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         // price
//                         Positioned(
//                           bottom: height * 0.015,
//                           right: width * 0.04,
//                           child: Text(
//                             Card['price'] as String,
//                             style: TextStyle(
//                               color: Colors.black,
//                               fontSize: width * 0.045,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         // arrow button
//                         Positioned(
//                           bottom: height * 0.012,
//                           left: width * 0.03,
//                           child: Container(
//                             width: width * 0.13,
//                             height: height * 0.05,
//                             decoration: BoxDecoration(
//                               color: Color(0xFF1F4E6B),
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             child: Center(
//                               child: Text(
//                                 "Villa",
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ---------- NAYA: state variables ----------
  final categories = ['ALL', 'Houses', 'Apparts', 'Villas'];
  int selectedCategory = 0; // 0 = ALL
  final Set<String> favorites =
      {}; // favourite cards ki images yahan save hongi

  // controllers build ke bahar, taake setState par page reset na ho
  final topController = PageController(viewportFraction: 0.85);
  final bottomController = PageController(viewportFraction: 0.7);

  // Firestore future ek hi baar banta hai, taake naam bar bar load na ho
  Future<DocumentSnapshot<Map<String, dynamic>>>? userFuture;

  @override
  void initState() {
    super.initState();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      userFuture = FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();
    }
  }

  @override
  void dispose() {
    topController.dispose();
    bottomController.dispose();
    super.dispose();
  }

  // ---------- NAYA: favourite on/off ----------
  void toggleFav(String id) {
    final isAdding = !favorites.contains(id);
    setState(() {
      if (isAdding) {
        favorites.add(id);
      } else {
        favorites.remove(id);
      }
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isAdding ? 'Added to Favourites' : 'Removed from Favourites',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height;
    final width = media.size.width;

    final uid = FirebaseAuth.instance.currentUser?.uid;
    final List<Map<String, dynamic>> Cards = [
      {
        'image': 'images/imgS6.jpg',
        'title': 'Sky Apartment',
        'subtitle': 'Bahawalpur',
        'price': '\$290/month',
        'icon': Icons.location_on,
        'type': 'Houses',
      },
      {
        'image': 'images/imgS7.jpg',
        'title': 'Sky Apartment',
        'subtitle': 'Bahawalpur',
        'price': '\$290/month',
        'icon': Icons.location_on,
        'type': 'Apparts',
      },
      {
        'image': 'images/imgS8.jpg',
        'title': 'Sky Apartment',
        'subtitle': 'Bahawalpur',
        'price': '\$290/month',
        'icon': Icons.location_on,
        'type': 'Villas',
      },
    ];
    final List<Map<String, dynamic>> undercards = [
      {
        'image': 'images/imgS3.jpg',
        'title': 'Sky Apartment',
        'subtitle': 'Bahawalpur',
        'price': '\$540/month',
        'icon': Icons.location_on,
        'rating': '⭐ 4.7',
        'type': 'Houses',
      },
      {
        'image': 'images/imgS4.jpg',
        'title': 'Sky Apartment',
        'subtitle': 'Bahawalpur',
        'price': '\$190/month',
        'icon': Icons.location_on,
        'rating': '⭐ 4.5',
        'type': 'Apparts',
      },
      {
        'image': 'images/imgS5.jpg',
        'title': 'Sky Apartment',
        'subtitle': 'Bahawalpur',
        'price': '\$320/month',
        'icon': Icons.location_on,
        'rating': '⭐ 3.9',
        'type': 'Villas',
      },
    ];

    final filteredCards = selectedCategory == 0
        ? Cards
        : Cards.where(
            (c) => c['type'] == categories[selectedCategory],
          ).toList();

    final filteredUnder = selectedCategory == 0
        ? undercards
        : undercards
              .where((c) => c['type'] == categories[selectedCategory])
              .toList();

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: height * 0.13,
            left: width * 0.04,
            child: uid == null
                ? const SizedBox.shrink()
                : FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                    future: userFuture, // badla: ab saved future use hota hai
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
                  SizedBox(
                    width: width * 0.28, // media query
                    child: Text(
                      "  Bahwalpur, PAK..",
                      maxLines: 1, // naya
                      overflow: TextOverflow.ellipsis, // naya
                      style: TextStyle(
                        fontSize: width * 0.035, // naya
                        fontWeight: FontWeight(500),
                        color: const Color.fromARGB(255, 96, 112, 97),
                      ),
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
            top: height * 0.255,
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
                  SizedBox(
                    width: width * 0.5, // media query
                    child: Text(
                      " Search houses, appartments etc..",
                      maxLines: 1, // naya
                      overflow: TextOverflow.ellipsis, // naya
                      style: TextStyle(
                        fontSize: width * 0.035, // naya
                        fontWeight: FontWeight(300),
                        color: const Color.fromARGB(255, 96, 112, 97),
                      ),
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.mic),
                ],
              ),
            ),
          ),

          // ---------- NAYA: 4 chips ki jagah ek tappable row ----------
          Positioned(
            top: height * 0.32,
            left: width * 0.08,
            right: width * 0.07,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(categories.length, (i) {
                final isSelected = selectedCategory == i;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = i; // chip ka number save
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: height * 0.06,
                    width: width * 0.18,
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blueGrey : Colors.transparent,
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        categories[i],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          // ---------- Upar wala PageView ----------
          Positioned(
            top: height * 0.42, // badla: pehle 0.3 tha
            left: 0,
            right: 0,
            height: height * 0.25, // badla: bottom: 0 hata kar height di
            child: PageView.builder(
              controller: topController, // badla
              scrollDirection: Axis.horizontal,
              itemCount: filteredCards.length, // badla
              itemBuilder: (context, i) {
                final Card = filteredCards[i]; // badla
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  margin: EdgeInsets.symmetric(horizontal: width * 0.02),
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                      bottomRight: Radius.circular(28),
                    ),
                    child: Stack(
                      fit: StackFit.expand, // naya
                      children: [
                        // image (Positioned hata diya)
                        Image.asset(Card['image'] as String, fit: BoxFit.cover),
                        // halki dark layer taake text nazar aaye
                        Container(color: Colors.black.withOpacity(0.3)),
                        // favorite icon (NAYA: tappable)
                        Positioned(
                          top: height * 0.015,
                          right: width * 0.03,
                          child: GestureDetector(
                            onTap: () => toggleFav(Card['image'] as String),
                            child: CircleAvatar(
                              radius: width * 0.04,
                              backgroundColor: Colors.white,
                              child: Icon(
                                favorites.contains(Card['image'])
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                size: width * 0.045,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ),
                        // title + location icon + subtitle
                        Positioned(
                          top: height * 0.02,
                          left: width * 0.04,
                          right: width * 0.14,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                Card['title'] as String,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: width * 0.055,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Card['icon'] as IconData,
                                    color: Colors.white70,
                                    size: width * 0.04,
                                  ),
                                  Expanded(
                                    child: Text(
                                      Card['subtitle'] as String,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: width * 0.033,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // price
                        Positioned(
                          bottom: height * 0.015,
                          right: width * 0.04,
                          child: Text(
                            Card['price'] as String,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: width * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // arrow button
                        Positioned(
                          bottom: 0,
                          left: 0,
                          child: Container(
                            width: width * 0.18,
                            height: height * 0.055,
                            decoration: BoxDecoration(
                              color: Color(0xFF1F4E6B),
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(24),
                              ),
                            ),
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            top: height * 0.44,
            left: width * 0.1,
            right: width * 0.1,
            bottom: 0,
            child: Row(
              children: [
                Text(
                  "Featured Estates",
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontWeight: FontWeight(600),
                  ),
                ),
                Spacer(),
                Text(
                  "Show all",
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontWeight: FontWeight(600),
                  ),
                ),
              ],
            ),
          ),

          // ---------- Neeche wala PageView ----------
          Positioned(
            top: height * 0.70, // badla: pehle 0.3 tha
            left: 0,
            right: 0,
            height: height * 0.22, // badla: bottom: 0 hata kar height di
            child: PageView.builder(
              controller: bottomController, // badla
              scrollDirection: Axis.horizontal,
              itemCount: filteredUnder.length, // badla
              itemBuilder: (context, i) {
                final Card = filteredUnder[i]; // badla
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black,
                      width: width * 0.002,
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  margin: EdgeInsets.symmetric(horizontal: width * 0.02),
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(30),

                    child: Stack(
                      children: [
                        Positioned(
                          top: 0,
                          bottom: 0,
                          left: 0,
                          right: width * 0.35,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Image.asset(
                              Card['image'] as String,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        // heart (NAYA: tappable)
                        Positioned(
                          top: height * 0.015,
                          left: width * 0.02,
                          child: GestureDetector(
                            onTap: () => toggleFav(Card['image'] as String),
                            child: CircleAvatar(
                              radius: width * 0.04,
                              backgroundColor: favorites.contains(Card['image'])
                                  ? const Color.fromARGB(255, 146, 205, 129)
                                  : Colors.grey,
                              child: Icon(
                                Icons.favorite,
                                size: width * 0.045,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        // title + location icon + subtitle
                        Positioned(
                          top: height * 0.02,
                          left: width * 0.33,
                          right: width * 0.14,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                Card['title'] as String,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: width * 0.055,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Card['icon'] as IconData,
                                    color: Colors.black,
                                    size: width * 0.04,
                                  ),
                                  Expanded(
                                    child: Text(
                                      Card['subtitle'] as String,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: width * 0.033,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: height * 0.080,
                          right: width * 0.2,
                          child: Text(
                            Card['rating'] as String,
                            style: TextStyle(
                              color: const Color.fromARGB(255, 70, 156, 62),
                              fontSize: width * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // price
                        Positioned(
                          bottom: height * 0.015,
                          right: width * 0.04,
                          child: Text(
                            Card['price'] as String,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: width * 0.045,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // arrow button
                        Positioned(
                          bottom: height * 0.012,
                          left: width * 0.03,
                          child: Container(
                            width: width * 0.13,
                            height: height * 0.05,
                            decoration: BoxDecoration(
                              color: Color(0xFF1F4E6B),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Center(
                              child: Text(
                                "Villa",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
