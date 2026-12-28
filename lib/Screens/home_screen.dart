import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:real_estate_application/Screens/creat_post_screen.dart';
import 'package:real_estate_application/Screens/my_posts.dart';
import 'package:real_estate_application/Screens/property_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;

  String userName = 'User';

  late Stream<QuerySnapshot<Map<String, dynamic>>> propertiesStream;

  @override
  void initState() {
    super.initState();

    getUserName();

    propertiesStream = FirebaseFirestore.instance
        .collection('properties')
        .snapshots();
  }

  Future<void> getUserName() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      final document = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (document.exists && mounted) {
        setState(() {
          userName = document.data()?['name'] ?? 'User';
        });
      }
    }
  }

  void openCreatePost() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CreatPostScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final height = media.size.height - media.padding.vertical;

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: propertiesStream,
      builder: (context, snapshot) {
        final allProperties = snapshot.data?.docs ?? [];

        final filteredProperties = allProperties.where((doc) {
          final property = doc.data();

          final status = (property['status'] ?? 'available')
              .toString()
              .toLowerCase();

          if (selectedTab == 0) {
            return status == 'available';
          } else {
            return status == 'sold' ||
                status == 'sold out' ||
                status == 'rented';
          }
        }).toList();

        final propertyCount = filteredProperties.length;

        Widget cardsContent;

        if (snapshot.hasError) {
          cardsContent = const Center(
            child: Text(
              'Something went wrong. Please try again.',
              style: TextStyle(color: Colors.red),
            ),
          );
        } else if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          cardsContent = const Center(
            child: CircularProgressIndicator(color: Color(0xFF1D6E47)),
          );
        } else if (allProperties.isEmpty) {
          cardsContent = const Center(
            child: Text(
              'No Properties Found',
              style: TextStyle(color: Colors.blueGrey, fontSize: 16),
            ),
          );
        } else if (filteredProperties.isEmpty) {
          cardsContent = Center(
            child: Text(
              selectedTab == 0
                  ? 'No Available Properties'
                  : 'No Sold Properties',
              style: const TextStyle(color: Colors.blueGrey, fontSize: 16),
            ),
          );
        } else {
          cardsContent = ListView.builder(
            padding: EdgeInsets.fromLTRB(width * 0.055, 0, width * 0.055, 100),
            itemCount: filteredProperties.length,
            itemBuilder: (context, index) {
              final property = filteredProperties[index].data();

              final imageUrl = property['imageUrl']?.toString() ?? '';

              final title = property['title']?.toString() ?? 'No Title';

              final location =
                  property['location']?.toString() ?? 'Location not available';

              final price = property['price']?.toString() ?? '0';

              final category = property['category']?.toString() ?? '';

              final status = property['status']?.toString() ?? 'available';

              final propertyType =
                  property['propertyType']?.toString() ??
                  property['type']?.toString() ??
                  property['propertyCategory']?.toString() ??
                  'Property';

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PropertyDetailsScreen(
                        propertyId: filteredProperties[index].id,
                        property: property,
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                            child: imageUrl.isNotEmpty
                                ? Image.network(
                                    imageUrl,
                                    height: height * 0.22,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        height: height * 0.22,
                                        width: double.infinity,
                                        color: Colors.grey.shade200,
                                        child: const Icon(
                                          Icons.broken_image,
                                          size: 45,
                                          color: Colors.grey,
                                        ),
                                      );
                                    },
                                  )
                                : Container(
                                    height: height * 0.22,
                                    width: double.infinity,
                                    color: Colors.grey.shade200,
                                    child: const Icon(
                                      Icons.image_not_supported,
                                      size: 45,
                                      color: Colors.grey,
                                    ),
                                  ),
                          ),

                          Positioned(
                            top: 12,
                            left: 12,
                            child: cardLabel(propertyType),
                          ),

                          Positioned(
                            top: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 13,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: status.toLowerCase() == 'available'
                                    ? const Color(0xFF1D6E47)
                                    : Colors.orange,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                status.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      Padding(
                        padding: EdgeInsets.all(width * 0.04),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                fontSize: width * 0.047,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF20382B),
                              ),
                            ),

                            const SizedBox(height: 9),

                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 18,
                                  color: Colors.blueGrey,
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    location,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 13),

                            const Divider(height: 1),

                            const SizedBox(height: 12),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Property Price',
                                  style: TextStyle(
                                    color: Colors.blueGrey,
                                    fontSize: 12,
                                  ),
                                ),
                                Flexible(
                                  child: Text(
                                    'Rs. $price',
                                    textAlign: TextAlign.end,
                                    style: TextStyle(
                                      fontSize: width * 0.043,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF1D6E47),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            Text(
                              category,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.blueGrey,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }

        return Scaffold(
          backgroundColor: const Color(0xFFF5F7F5),
          body: SafeArea(
            child: Stack(
              children: [
                Positioned(
                  top: height * 0.035,
                  left: width * 0.06,
                  right: width * 0.06,
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'WELCOME $userName',
                              style: TextStyle(
                                color: Colors.blueGrey,
                                fontSize: width * 0.032,
                                letterSpacing: 2,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              'Find Your Dream Home',
                              style: TextStyle(
                                fontSize: width * 0.062,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1D6E47),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  top: height * 0.15,
                  left: width * 0.055,
                  right: width * 0.055,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MyPosts()),
                      );
                    },
                    child: Container(
                      height: height * 0.095,
                      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: width * 0.11,
                            width: width * 0.11,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F2EC),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Icon(
                              Icons.home_work_outlined,
                              color: Color(0xFF1D6E47),
                            ),
                          ),

                          SizedBox(width: width * 0.035),

                          const Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'View Your Posts',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF20382B),
                                  ),
                                ),

                                SizedBox(height: 4),

                                Text(
                                  'Manage your properties',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.blueGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Color(0xFF1D6E47),
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: height * 0.275,
                  left: width * 0.055,
                  right: width * 0.055,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Explore Properties',
                        style: TextStyle(
                          fontSize: width * 0.052,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF20382B),
                        ),
                      ),

                      Text(
                        '$propertyCount Properties',
                        style: const TextStyle(
                          color: Colors.blueGrey,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  top: height * 0.335,
                  left: width * 0.055,
                  right: width * 0.055,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8EDE9),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        tabButton('For Sale/Rent', 0),
                        tabButton('All Sold properties', 1),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: height * 0.405,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: cardsContent,
                ),

                Positioned(
                  left: width * 0.2,
                  bottom: 12,
                  child: GestureDetector(
                    onTap: openCreatePost,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.13,
                        vertical: 13,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1D6E47),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF1D6E47).withOpacity(0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.add, color: Colors.white, size: 25),

                          const SizedBox(width: 7),

                          Text(
                            'Create Post',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: width * 0.04,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget tabButton(String title, int index) {
    final selected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 43,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF1D6E47) : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: selected ? Colors.white : const Color(0xFF52665A),
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget cardLabel(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF1D6E47),
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
