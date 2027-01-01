
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:real_estate_application/Screens/chat_screen.dart';
import 'package:real_estate_application/Screens/chat_service.dart';

class PropertyDetailsScreen extends StatefulWidget {
  final String propertyId;
  final Map<String, dynamic> property;

  const PropertyDetailsScreen({
    super.key,
    required this.propertyId,
    required this.property,
  });

  @override
  State<PropertyDetailsScreen> createState() =>
      _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  final ChatService chatService = ChatService();

  bool isLoading = false;
  bool isOpeningChat = false;

  final Color green = const Color(0xFF1D6E47);
  final Color darkGreen = const Color(0xFF20382B);

  // Current logged-in user UID
  String get currentUserId =>
      FirebaseAuth.instance.currentUser?.uid ?? '';

  // Property owner's UID
  String get ownerId =>
      (widget.property['userId'] ??
              widget.property['ownerId'] ??
              '')
          .toString();

  // Check whether current user owns this property
  bool get isOwner =>
      currentUserId.isNotEmpty && currentUserId == ownerId;

  String get title =>
      widget.property['title']?.toString() ?? 'No Title';

  String get description =>
      widget.property['description']?.toString() ??
      'No description available';

  String get location =>
      widget.property['location']?.toString() ?? 'No Location';

  String get price =>
      widget.property['price']?.toString() ?? '0';

  String get imageUrl =>
      widget.property['imageUrl']?.toString() ?? '';

  String get propertyType =>
      (widget.property['propertyType'] ??
              widget.property['type'] ??
              widget.property['propertyCategory'] ??
              'Property')
          .toString();

  String get purpose =>
      (widget.property['purpose'] ??
              widget.property['category'] ??
              '')
          .toString();

  String get size =>
      (widget.property['size'] ??
              widget.property['area'] ??
              'Not specified')
          .toString();

  String get status =>
      (widget.property['status'] ?? 'available')
          .toString()
          .toLowerCase();

  bool get isAvailable => status == 'available';

  String get requiredStatus {
    if (purpose.toLowerCase().contains('rent')) {
      return 'rented';
    }
    return 'sold';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),

      appBar: AppBar(
        title: const Text(
          'Property Details',
          style: TextStyle(
            color: Color(0xFF20382B),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: darkGreen,
        elevation: 1,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // PROPERTY IMAGE
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: imageUrl.isNotEmpty
                      ? Image.network(
                          imageUrl,
                          width: double.infinity,
                          height: 230,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return imagePlaceholder();
                          },
                        )
                      : imagePlaceholder(),
                ),

                Positioned(
                  top: 12,
                  left: 12,
                  child: propertyBadge(),
                ),

                Positioned(
                  top: 12,
                  right: 12,
                  child: statusBadge(),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // TITLE
            Text(
              title,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),

            const SizedBox(height: 8),

            // LOCATION
            Row(
              children: [
                Icon(
                  Icons.location_on,
                  color: green,
                  size: 19,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    location,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // PRICE
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Property Price',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Rs. $price',
                    style: TextStyle(
                      color: green,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // PROPERTY INFORMATION
            sectionTitle('Property Information'),

            informationRow('Property Type', propertyType),
            informationRow('Property Size', size),
            informationRow('Listing Type', purpose),
            informationRow('Status', status.toUpperCase()),

            const SizedBox(height: 20),

            // DESCRIPTION
            sectionTitle('Description'),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                description,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.6,
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // PROPERTY OWNER
            sectionTitle('Property Owner'),

            ownerInformation(),

            const SizedBox(height: 25),

            // ACTION BUTTONS
            if (isOwner)
              ownerActions()
            else
              otherUserActions(),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  // IMAGE PLACEHOLDER
  Widget imagePlaceholder() {
    return Container(
      width: double.infinity,
      height: 230,
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.home_work,
        size: 65,
        color: Colors.grey,
      ),
    );
  }

  // PROPERTY PURPOSE BADGE
  Widget propertyBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: green,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        purpose.isEmpty ? 'Property' : purpose,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // STATUS BADGE
  Widget statusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: isAvailable ? Colors.green : Colors.red,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // SECTION TITLE
  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.bold,
          color: darkGreen,
        ),
      ),
    );
  }

  // INFORMATION ROW
  Widget informationRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: darkGreen,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // OWNER INFORMATION FROM FIRESTORE
  Widget ownerInformation() {
    if (ownerId.isEmpty) {
      return const Text('Owner information unavailable.');
    }

    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance
          .collection('users')
          .doc(ownerId)
          .get(),

      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError || !snapshot.hasData ||
            !snapshot.data!.exists) {
          return const Text('Owner information unavailable.');
        }

        final ownerData =
            snapshot.data!.data() as Map<String, dynamic>;

        final ownerName =
            ownerData['name']?.toString() ?? 'Unknown User';

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: const Color(0xFFE8F2EC),
                child: Icon(
                  Icons.person,
                  color: green,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  ownerName,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // OWNER ACTIONS
  Widget ownerActions() {
    if (!isAvailable) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text(
          'This property is no longer available.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    final isRent =
        purpose.toLowerCase().contains('rent');

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : updatePropertyStatus,

        style: ElevatedButton.styleFrom(
          backgroundColor: green,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        child: isLoading
            ? const CircularProgressIndicator(
                color: Colors.white,
              )
            : Text(
                isRent ? 'Mark as Rented' : 'Mark as Sold Out',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  // OTHER USERS' ACTIONS
  Widget otherUserActions() {
    if (!isAvailable) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text(
          'Sorry! This property is no longer available.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: isOpeningChat ? null : openChat,

        icon: isOpeningChat
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : const Icon(Icons.chat),

        label: Text(
          isOpeningChat ? 'Opening Chat...' : 'Chat with Owner',
        ),

        style: ElevatedButton.styleFrom(
          backgroundColor: green,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // OPEN CHAT WITH PROPERTY OWNER
  Future<void> openChat() async {
    if (ownerId.isEmpty || ownerId == currentUserId) {
      return;
    }

    setState(() {
      isOpeningChat = true;
    });

    try {
      // Create a new conversation or get the existing one.
      final chatId =
          await chatService.createOrGetChat(ownerId);

      if (!mounted) return;

      // Navigate to ChatScreen.
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ChatScreen(
            chatId: chatId,
            otherUserId: ownerId,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to open chat: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isOpeningChat = false;
        });
      }
    }
  }

  // UPDATE PROPERTY STATUS
  Future<void> updatePropertyStatus() async {
    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseFirestore.instance
          .collection('properties')
          .doc(widget.propertyId)
          .update({
        'status': requiredStatus,
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            requiredStatus == 'rented'
                ? 'Property marked as rented.'
                : 'Property marked as sold out.',
          ),
        ),
      );

      setState(() {
        isLoading = false;
      });

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to update property: $e'),
        ),
      );

      setState(() {
        isLoading = false;
      });
    }
  }
}
