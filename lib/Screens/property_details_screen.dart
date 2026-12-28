import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PropertyDetailsScreen extends StatefulWidget {
  final String propertyId;
  final Map<String, dynamic> property;

  const PropertyDetailsScreen({
    super.key,
    required this.propertyId,
    required this.property,
  });

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  bool isLoading = false;

  final Color green = Color(0xFF1D6E47);
  final Color darkGreen = Color(0xFF20382B);

  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? '';

  String get ownerId =>
      (widget.property['userId'] ?? widget.property['ownerId'] ?? '')
          .toString();

  bool get isOwner => currentUserId.isNotEmpty && currentUserId == ownerId;

  String get title => widget.property['title']?.toString() ?? 'No Title';

  String get description =>
      widget.property['description']?.toString() ?? 'No description available.';

  String get location =>
      widget.property['location']?.toString() ?? 'Location not available';

  String get price => widget.property['price']?.toString() ?? '0';

  String get imageUrl => widget.property['imageUrl']?.toString() ?? '';

  String get propertyType =>
      (widget.property['propertyType'] ??
              widget.property['type'] ??
              widget.property['propertyCategory'] ??
              'Property')
          .toString();

  String get purpose =>
      (widget.property['purpose'] ?? widget.property['category'] ?? '')
          .toString();

  String get status => (widget.property['status'] ?? 'available').toString();

  bool get isAvailable => status.toLowerCase() == 'available';

  String get requiredStatus {
    final value = purpose.toLowerCase();

    if (value.contains('rent')) {
      return 'rented';
    }

    return 'sold';
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;

    return Scaffold(
      backgroundColor: Color(0xFFF5F7F5),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: darkGreen,
        title: Text(
          'Property Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: width * 0.65,
                  width: double.infinity,
                  child: imageUrl.isNotEmpty
                      ? Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return imagePlaceholder();
                          },
                        )
                      : imagePlaceholder(),
                ),

                Positioned(
                  top: 15,
                  left: 15,
                  child: propertyBadge(propertyType),
                ),

                Positioned(top: 15, right: 15, child: statusBadge(status)),
              ],
            ),

            Padding(
              padding: EdgeInsets.all(width * 0.055),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: width * 0.065,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),

                  SizedBox(height: 12),

                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, color: green, size: 21),
                      SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          location,
                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Property Price',
                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 7),
                        Text(
                          'Rs. $price',
                          style: TextStyle(
                            color: green,
                            fontSize: width * 0.065,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 22),

                  sectionTitle('Property Information'),

                  SizedBox(height: 12),

                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        informationRow(
                          Icons.home_work_outlined,
                          'Property Type',
                          propertyType,
                        ),
                        Divider(height: 22),

                        informationRow(Icons.sell_outlined, 'Purpose', purpose),

                        Divider(height: 22),

                        informationRow(
                          Icons.info_outline,
                          'Availability',
                          status.toUpperCase(),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 22),

                  sectionTitle('Description'),

                  SizedBox(height: 10),

                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      description,
                      style: TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ),

                  SizedBox(height: 22),

                  sectionTitle('Property Owner'),

                  SizedBox(height: 12),

                  ownerInformation(),

                  SizedBox(height: 25),

                  if (isOwner) ownerActions() else otherUserActions(),

                  SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget imagePlaceholder() {
    return Container(
      color: Colors.grey.shade200,
      child: Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          size: 55,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget propertyBadge(String value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        value,
        style: TextStyle(
          color: green,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget statusBadge(String value) {
    final available = value.toLowerCase() == 'available';

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: available ? green : Colors.orange,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        value.toUpperCase(),
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget sectionTitle(String value) {
    return Text(
      value,
      style: TextStyle(
        color: darkGreen,
        fontSize: 19,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget informationRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: green, size: 21),
        SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: TextStyle(color: Colors.blueGrey, fontSize: 13),
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              color: darkGreen,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  Widget ownerInformation() {
    if (ownerId.isEmpty) {
      return Text('Owner information not available.');
    }

    return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      future: FirebaseFirestore.instance.collection('users').doc(ownerId).get(),

      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || !snapshot.data!.exists) {
          return Text('Owner information not available.');
        }

        final ownerData = snapshot.data!.data() ?? {};

        final ownerName = ownerData['name']?.toString() ?? 'Property Owner';

        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: Color(0xFFE8F2EC),
                child: Icon(Icons.person, color: green, size: 28),
              ),

              SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ownerName,
                      style: TextStyle(
                        color: darkGreen,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Property Owner',
                      style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget ownerActions() {
    if (!isAvailable) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Color(0xFFE8F2EC),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          'Your property is ${status.toUpperCase()}.',
          textAlign: TextAlign.center,
          style: TextStyle(color: green, fontWeight: FontWeight.bold),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle('Manage Your Property'),

        SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: isLoading ? null : updatePropertyStatus,
            icon: isLoading
                ? SizedBox(
                    height: 19,
                    width: 19,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Icon(Icons.check_circle_outline),

            label: Text(
              isLoading
                  ? 'Updating...'
                  : requiredStatus == 'sold'
                  ? 'Mark as Sold Out'
                  : 'Mark as Rented',
            ),

            style: ElevatedButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget otherUserActions() {
    if (!isAvailable) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Color(0xFFFFF1DF),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          'Sorry! This property is no longer available.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.deepOrange,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Chat screen navigation will be connected next.'),
            ),
          );
        },

        icon: Icon(Icons.chat_outlined),
        label: Text('Chat with Owner'),

        style: ElevatedButton.styleFrom(
          backgroundColor: green,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  Future<void> updatePropertyStatus() async {
    final newStatus = requiredStatus;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Confirm Status'),
          content: Text(
            newStatus == 'sold'
                ? 'Are you sure you want to mark this property as Sold Out?'
                : 'Are you sure you want to mark this property as Rented?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.white,
              ),
              child: Text('Confirm'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseFirestore.instance
          .collection('properties')
          .doc(widget.propertyId)
          .update({'status': newStatus});

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            newStatus == 'sold'
                ? 'Property marked as Sold Out.'
                : 'Property marked as Rented.',
          ),
          backgroundColor: green,
        ),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to update property: $error'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
