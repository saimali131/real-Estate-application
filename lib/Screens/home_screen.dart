import 'package:flutter/material.dart';
import 'package:real_estate_application/Screens/creat_post_screen.dart';
import 'package:real_estate_application/Screens/my_posts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;

  final List<Map<String, String>> properties = [
    {
      'image': 'images/imgS6.jpg',
      'title': 'Sky Apartment',
      'location': 'Bahawalpur, Pakistan',
      'price': 'Rs. 1.5 Crore',
      'status': 'For Sale',
      'type': 'Apartment',
    },
    {
      'image': 'images/imgS7.jpg',
      'title': 'Luxury Family House',
      'location': 'Multan, Pakistan',
      'price': 'Rs. 2 Crore',
      'status': 'For Sale',
      'type': 'House',
    },
    {
      'image': 'images/imgS8.jpg',
      'title': 'Modern Villa',
      'location': 'Lahore, Pakistan',
      'price': 'Rs. 3 Crore',
      'status': 'For Sale',
      'type': 'Villa',
    },
    {
      'image': 'images/imgS3.jpg',
      'title': 'Family House',
      'location': 'Bahawalpur, Pakistan',
      'price': 'Rs. 90 Lac',
      'status': 'Sold',
      'type': 'House',
    },
  ];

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

    final filteredProperties = properties.where((property) {
      return selectedTab == 0
          ? property['status'] == 'For Sale'
          : property['status'] == 'Sold';
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),
      body: SafeArea(
        child: Stack(
          children: [
            // Greeting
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
                          'WELCOME ',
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

            // View Your Posts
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

            // Explore Properties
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
                    '${filteredProperties.length} Properties',
                    style: const TextStyle(
                      color: Colors.blueGrey,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            // For Sale and Sold Tabs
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

            // Property Cards - Only This Part Scrolls
            Positioned(
              top: height * 0.405,
              left: 0,
              right: 0,
              bottom: 0,
              child: ListView.builder(
                padding: EdgeInsets.fromLTRB(
                  width * 0.055,
                  0,
                  width * 0.055,
                  100,
                ),
                itemCount: filteredProperties.length,
                itemBuilder: (context, index) {
                  final property = filteredProperties[index];

                  return Container(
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
                        // Image
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                              child: Image.asset(
                                property['image']!,
                                height: height * 0.22,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            Positioned(
                              top: 12,
                              left: 12,
                              child: cardLabel(property['type']!),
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
                                  color: property['status'] == 'Sold'
                                      ? Colors.orange
                                      : const Color(0xFF1D6E47),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  property['status']!,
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

                        // Details
                        Padding(
                          padding: EdgeInsets.all(width * 0.04),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                property['title']!,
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
                                      property['location']!,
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                      property['price']!,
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
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Floating Create Post Button
            Positioned(
              right: width * 0.045,
              bottom: 12,
              child: GestureDetector(
                onTap: openCreatePost,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.045,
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
