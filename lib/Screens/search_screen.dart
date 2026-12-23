
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SearchScreen extends StatefulWidget {
  const  SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String? categories;

  final TextEditingController searchController =
      TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

                SizedBox(height: 25),

              // Heading
              RichText(
                text:   TextSpan(
                  text: 'Search Here any ',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                  children: [
                    TextSpan(
                      text: 'Location.',
                      style: TextStyle(
                        color: Color.fromARGB(255, 38, 132, 87),
                      ),
                    ),
                  ],
                ),
              ),

                SizedBox(height: 25),

              // Search Location
              TextFormField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: 'Search Location',
                  prefixIcon:   Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon:   Icon(Icons.clear),
                    onPressed: () {
                      searchController.clear();
                      setState(() {});
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

                SizedBox(height: 20),

              // Category Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [

                  // For Rent
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        categories = categories == 'For Rent'
                            ? null
                            : 'For Rent';
                      });
                    },
                    child: Container(
                      height: 45,
                      width: width * 0.35,
                      decoration: BoxDecoration(
                        color: categories == 'For Rent'
                            ? Colors.blueGrey
                            :   Color.fromARGB(
                                255, 168, 171, 168),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.black),
                      ),
                      child:   Center(
                        child: Text(
                          'For Rent',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // For Sale
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        categories = categories == 'For Sale'
                            ? null
                            : 'For Sale';
                      });
                    },
                    child: Container(
                      height: 45,
                      width: width * 0.35,
                      decoration: BoxDecoration(
                        color: categories == 'For Sale'
                            ? Colors.blueGrey
                            :   Color.fromARGB(
                                255, 168, 171, 168),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.black),
                      ),
                      child:   Center(
                        child: Text(
                          'For Sale',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

                SizedBox(height: 25),

                Text(
                'Search Results',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

                SizedBox(height: 12),

              // Firestore Properties
              Expanded(
                child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: FirebaseFirestore.instance
                      .collection('properties')
                      .snapshots(),

                  builder: (context, snapshot) {

                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return   Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (snapshot.hasError) {
                      return   Center(
                        child: Text('Something went wrong'),
                      );
                    }

                    if (!snapshot.hasData ||
                        snapshot.data!.docs.isEmpty) {
                      return   Center(
                        child: Text('No Properties Found'),
                      );
                    }

                    // Get Search Text
                    final searchLocation =
                        searchController.text.trim().toLowerCase();

                    // Filter Properties
                    final filteredProperties =
                        snapshot.data!.docs.where((doc) {

                      final property = doc.data();

                      final location =
                          property['location']
                              ?.toString()
                              .toLowerCase() ?? '';

                      final category =
                          property['category']?.toString() ?? '';

                      final status =
                          property['status']
                              ?.toString()
                              .toLowerCase() ?? 'available';

                      // Location Filter
                      final locationMatch =
                          location.contains(searchLocation);

                      // Category Filter
                      final categoryMatch =
                          categories == null ||
                          category == categories;

                      // Available Properties Only
                      final statusMatch =
                          status == 'available';

                      return locationMatch &&
                          categoryMatch &&
                          statusMatch;
                    }).toList();

                    if (filteredProperties.isEmpty) {
                      return   Center(
                        child: Text(
                          'No matching properties found',
                          style: TextStyle(fontSize: 16),
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: filteredProperties.length,
                      itemBuilder: (context, index) {

                        final property =
                            filteredProperties[index].data();

                        final imageUrl =
                            property['imageUrl']?.toString() ?? '';

                        final title =
                            property['title']?.toString() ?? 'No Title';

                        final location =
                            property['location']?.toString() ??
                            'Location not available';

                        final price =
                            property['price']?.toString() ?? '0';

                        final category =
                            property['category']?.toString() ?? '';

                        return Card(
                          margin:   EdgeInsets.only(bottom: 15),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding:   EdgeInsets.all(10),
                            child: Row(
                              children: [

                                // Property Image
                                ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(12),
                                  child: imageUrl.isNotEmpty
                                      ? Image.network(
                                          imageUrl,
                                          height: 110,
                                          width: 110,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                            return Container(
                                              height: 110,
                                              width: 110,
                                              color: Colors.grey.shade300,
                                              child:   Icon(
                                                Icons.home,
                                                size: 40,
                                              ),
                                            );
                                          },
                                        )
                                      : Container(
                                          height: 110,
                                          width: 110,
                                          color: Colors.grey.shade300,
                                          child:   Icon(
                                            Icons.home,
                                            size: 40,
                                          ),
                                        ),
                                ),

                                  SizedBox(width: 12),

                                // Property Details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [

                                      Text(
                                        title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:   TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                        SizedBox(height: 8),

                                      Row(
                                        children: [
                                            Icon(
                                            Icons.location_on,
                                            size: 16,
                                            color: Colors.green,
                                          ),
                                          Expanded(
                                            child: Text(
                                              location,
                                              maxLines: 1,
                                              overflow:
                                                  TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),

                                        SizedBox(height: 8),

                                      Text(
                                        'Rs. $price',
                                        style:   TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green,
                                        ),
                                      ),

                                        SizedBox(height: 5),

                                      Text(
                                        category,
                                        style:   TextStyle(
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
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
