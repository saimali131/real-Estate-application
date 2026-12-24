
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:real_estate_application/Screens/start_screen2.dart';

// class StartScreen extends StatefulWidget {
//   const StartScreen({super.key});

//   @override
//   State<StartScreen> createState() => _StartScreenState();
// }

// class _StartScreenState extends State<StartScreen> {

//   @override
//   void initState() {
//     super.initState();

     
//     Timer( Duration(seconds: 2), () {
//       if (!mounted) return;

//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) =>  StartScreen2(),
//         ),
//       );
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final media = MediaQuery.of(context);
//     final height = media.size.height - media.padding.bottom;
//     final width = media.size.width;

//     return Scaffold(
//       body: Stack(
//         children: [
//           Container(
//             height: height,
//             width: width,
//             decoration: const BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage("images/imgSP.jpg"),
//                 fit: BoxFit.fill,
//               ),
//             ),
//           ),

//           Container(
//             height: height,
//             width: width,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Colors.black.withOpacity(0.15),
//                   Colors.transparent,
//                   Colors.black.withOpacity(0.75),
//                 ],
//               ),
//             ),
//           ),

//           Positioned(
//             top: height * 0.89,
//             left: 0,
//             right: 0,
//             child:  Center(
//               child: Text(
//                 "Made with ♥",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 13,
//                   fontWeight: FontWeight.w500,
//                   letterSpacing: 1,
//                 ),
//               ),
//             ),
//           ),

//           Positioned(
//             top: height * 0.92,
//             left: 0,
//             right: 0,
//             child: const Center(
//               child: Text(
//                 "V.0.2",
//                 style: TextStyle(
//                   color: Colors.white70,
//                   fontSize: 11,
//                   letterSpacing: 1.5,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


//this is a splash screen we have added this in beggining when we use logo we have to remove
//--this splash screen and logo take place of splash screen.