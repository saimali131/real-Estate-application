import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String? categories;

  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height - media.padding.bottom;
    final width = media.size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: height * 0.07,
            left: width * 0.04,
            child: Text.rich(
              TextSpan(
                text: "Search Here any ",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight(700)),
                children: [
                  TextSpan(
                    text: "Location.",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight(700),
                      color: const Color.fromARGB(255, 38, 132, 87),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search Field
          Positioned(
            top: height * 0.15,
            left: width * 0.1,
            right: width * 0.1,
            child: TextFormField(
              decoration: InputDecoration(
                hintText: "Search Location",
                prefixIcon: Icon(Icons.search, color: Colors.black),
                contentPadding: EdgeInsets.symmetric(horizontal: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),

              controller: searchController,

              onFieldSubmitted: (value) {
                print(searchController.text);
                print(categories);
              },
            ),
          ),

          // For Rent Button
          Positioned(
            top: height * 0.28,
            left: width * 0.15,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  categories = 'For Rent';
                });
              },
              child: Container(
                height: height * 0.06,
                width: width * 0.3,
                decoration: BoxDecoration(
                  color: categories == 'For Rent'
                      ? Colors.blueGrey
                      : const Color.fromARGB(255, 168, 171, 168),
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "For Rent",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight(500),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: height * 0.28,
            left: width * 0.55,
            child: GestureDetector(
              onTap: () {
                // CHANGED 6: For Sale bhi select hogi
                setState(() {
                  categories = 'For Sale';
                });
              },
              child: Container(
                height: height * 0.06,
                width: width * 0.3,
                decoration: BoxDecoration(
                  color: categories == 'For Sale'
                      ? Colors.blueGrey
                      : const Color.fromARGB(255, 168, 171, 168),
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    "For Sale",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight(500),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: height * 0.5,
            left: width * 0.1,
            right: width * 0.1,
            bottom: height * 0.1,
            child: SingleChildScrollView(child: Container(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}
