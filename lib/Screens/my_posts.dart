import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MyPosts extends StatefulWidget {
  const MyPosts({super.key});

  @override
  State<MyPosts> createState() => _MyPostsState();
}

class _MyPostsState extends State<MyPosts> {
  late Stream<QuerySnapshot<Map<String, dynamic>>> postsStream;

  @override
  void initState() {
    super.initState();

    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      postsStream = FirebaseFirestore.instance
          .collection('properties')
          .where('userId', isEqualTo: user.uid)
          .snapshots();
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final width = MediaQuery.of(context).size.width;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('Please login to view your posts')),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7F5),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF1D6E47)),
        ),
        title: const Text(
          'My Properties',
          style: TextStyle(
            color: Color(0xFF20382B),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: postsStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF1D6E47)),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Something went wrong. Please try again.'),
            );
          }

          final posts = snapshot.data?.docs ?? [];

          if (posts.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.home_work_outlined,
                    size: 65,
                    color: Colors.blueGrey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'You have not created any posts yet.',
                    style: TextStyle(fontSize: 15, color: Colors.blueGrey),
                  ),
                ],
              ),
            );
          }

          return ListView(
            padding: EdgeInsets.fromLTRB(width * 0.045, 12, width * 0.045, 25),
            children: [
              Text(
                'Manage your property listings',
                style: TextStyle(
                  fontSize: width * 0.04,
                  color: Colors.blueGrey,
                ),
              ),

              const SizedBox(height: 18),

              ...posts.map((doc) {
                final property = doc.data();

                final title = property['title']?.toString() ?? 'No Title';

                final location =
                    property['location']?.toString() ??
                    'Location not available';

                final price = property['price']?.toString() ?? '0';

                final imageUrl = property['imageUrl']?.toString() ?? '';

                  
                final category = (property['category'] ?? '')
                    .toString()
                    .trim()
                    .toLowerCase();

                  
                final status = (property['status'] ?? 'available')
                    .toString()
                    .trim()
                    .toLowerCase();

                final propertyType =
                    property['propertyType']?.toString() ??
                    property['type']?.toString() ??
                    property['propertyCategory']?.toString() ??
                    'Property';

                final isAvailable = status == 'available';

                final isForSale = category == 'for sale';
                final isForRent = category == 'for rent';

                  
                final canMarkSold = isAvailable && isForSale;
                final canMarkRented = isAvailable && isForRent;

                return Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                        child: imageUrl.isNotEmpty
                            ? Image.network(
                                imageUrl,
                                height: 190,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return imagePlaceholder();
                                },
                              )
                            : imagePlaceholder(),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                              
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8F2EC),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    propertyType,
                                    style: const TextStyle(
                                      color: Color(0xFF1D6E47),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isAvailable
                                        ? const Color(0xFFE8F2EC)
                                        : Colors.orange.shade100,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    status.toUpperCase(),
                                    style: TextStyle(
                                      color: isAvailable
                                          ? const Color(0xFF1D6E47)
                                          : Colors.deepOrange,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 13),

                              
                            Text(
                              title,
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF20382B),
                              ),
                            ),

                            const SizedBox(height: 8),

                              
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
                                      color: Colors.blueGrey,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            Text(
                              category == 'for sale'
                                  ? 'For Sale'
                                  : category == 'for rent'
                                  ? 'For Rent'
                                  : category,
                              style: const TextStyle(
                                color: Colors.blueGrey,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(height: 12),
                            const Divider(),
                            const SizedBox(height: 12),

                              
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Property Price',
                                  style: TextStyle(
                                    color: Colors.blueGrey,
                                    fontSize: 13,
                                  ),
                                ),
                                Flexible(
                                  child: Text(
                                    'Rs. $price',
                                    style: const TextStyle(
                                      color: Color(0xFF1D6E47),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                              
                            if (canMarkSold) ...[
                              const Text(
                                'Update Property Status',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF20382B),
                                ),
                              ),
                              const SizedBox(height: 10),

                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    openCommissionScreen(
                                      context: context,
                                      propertyId: doc.id,
                                      property: property,
                                      selectedStatus: 'sold',
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF1D6E47),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text(
                                    'Mark as Sold',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ] else if (canMarkRented) ...[
                              const Text(
                                'Update Property Status',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF20382B),
                                ),
                              ),
                              const SizedBox(height: 10),

                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    openCommissionScreen(
                                      context: context,
                                      propertyId: doc.id,
                                      property: property,
                                      selectedStatus: 'rented',
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF1D6E47),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text(
                                    'Mark as Rented',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ] else if (!isAvailable) ...[
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8F2EC),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  status == 'sold'
                                      ? 'This property has been sold.'
                                      : status == 'rented'
                                      ? 'This property has been rented.'
                                      : 'Property status: $status',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Color(0xFF1D6E47),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ] else ...[
                              const Text(
                                'Property category is missing or invalid.',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }

  Widget imagePlaceholder() {
    return Container(
      height: 190,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.image_not_supported_outlined,
        size: 45,
        color: Colors.grey,
      ),
    );
  }

  void openCommissionScreen({
    required BuildContext context,
    required String propertyId,
    required Map<String, dynamic> property,
    required String selectedStatus,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CommissionScreen(
          propertyId: propertyId,
          property: property,
          selectedStatus: selectedStatus,
        ),
      ),
    );
  }
}

  
  
  

class CommissionScreen extends StatefulWidget {
  final String propertyId;
  final Map<String, dynamic> property;
  final String selectedStatus;

  const CommissionScreen({
    super.key,
    required this.propertyId,
    required this.property,
    required this.selectedStatus,
  });

  @override
  State<CommissionScreen> createState() => _CommissionScreenState();
}

class _CommissionScreenState extends State<CommissionScreen> {
  bool isLoading = false;

  double get propertyPrice {
    final value = widget.property['price'];

    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(value.toString().replaceAll(',', '').trim()) ?? 0;
  }

  double get commissionRate {
    return widget.selectedStatus == 'sold' ? 0.01 : 0.05;
  }

  double get commissionAmount {
    return propertyPrice * commissionRate;
  }

  Future<void> confirmPaymentSent() async {
    if (isLoading) return;

    setState(() {
      isLoading = true;
    });

    try {
      final propertyRef = FirebaseFirestore.instance
          .collection('properties')
          .doc(widget.propertyId);

        
        
      await FirebaseFirestore.instance.runTransaction((transaction) async {
        final document = await transaction.get(propertyRef);

        if (!document.exists) {
          throw Exception('Property not found.');
        }

        final data = document.data()!;

        final category = (data['category'] ?? '')
            .toString()
            .trim()
            .toLowerCase();

        final currentStatus = (data['status'] ?? '')
            .toString()
            .trim()
            .toLowerCase();

        final correctStatus = category == 'for sale'
            ? 'sold'
            : category == 'for rent'
            ? 'rented'
            : '';

        if (correctStatus.isEmpty ||
            correctStatus != widget.selectedStatus ||
            currentStatus != 'available') {
          throw Exception(
            'Property category or status has changed. Please go back and refresh.',
          );
        }

        final priceValue = data['price'];
        double actualPrice;

        if (priceValue is num) {
          actualPrice = priceValue.toDouble();
        } else {
          actualPrice =
              double.tryParse(
                priceValue.toString().replaceAll(',', '').trim(),
              ) ??
              0;
        }

        if (actualPrice <= 0) {
          throw Exception('Invalid property price.');
        }

        final actualRate = correctStatus == 'sold' ? 0.01 : 0.05;

        final actualCommission = actualPrice * actualRate;

        transaction.update(propertyRef, {
          'status': correctStatus,
          'commissionAmount': actualCommission,
          'commissionRate': actualRate,
          'commissionPaymentStatus': 'submitted',
          'commissionSubmittedAt': FieldValue.serverTimestamp(),
        });
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Payment confirmation submitted successfully.'),
          backgroundColor: Color(0xFF1D6E47),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSold = widget.selectedStatus == 'sold';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7F5),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF1D6E47)),
        ),
        title: const Text(
          'Commission Details',
          style: TextStyle(
            color: Color(0xFF20382B),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1D6E47),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.receipt_long_outlined,
                    color: Colors.white,
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isSold ? 'Property Sold' : 'Property Rented',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isSold ? 'Sale Commission: 1%' : 'Rental Commission: 5%',
                    style: const TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'Property Information',
              style: TextStyle(
                color: Color(0xFF20382B),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            commissionInfoRow(
              'Property',
              widget.property['title']?.toString() ?? 'No Title',
            ),

            commissionInfoRow('Status', isSold ? 'Sold' : 'Rented'),

            commissionInfoRow(
              'Property Price',
              'Rs. ${propertyPrice.toStringAsFixed(0)}',
            ),

            const SizedBox(height: 15),

              
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFF1D6E47).withOpacity(0.2),
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    'Your Commission Amount',
                    style: TextStyle(color: Colors.blueGrey, fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Rs. ${commissionAmount.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: Color(0xFF1D6E47),
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Rules and Terms',
              style: TextStyle(
                color: Color(0xFF20382B),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            termsItem(
              'The commission is calculated according to the property price.',
            ),

            termsItem(
              'For a sold property, the commission is 1% of the total sale price.',
            ),

            termsItem(
              'For a rented property, the commission is 5% of the rental amount entered as the property price.',
            ),

            termsItem(
              'Please send the required commission payment and submit your payment confirmation.',
            ),

            termsItem(
              'The admin will verify the payment before considering the commission settled.',
            ),

            termsItem(
              'Failure to pay the applicable commission may result in account suspension or other action by the admin after review.',
            ),

            const SizedBox(height: 15),

            const Text(
              'Payment Instructions',
              style: TextStyle(
                color: Color(0xFF20382B),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Please obtain the official payment details from the administrator before sending your commission.',
              style: TextStyle(
                color: Colors.blueGrey,
                fontSize: 13,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

              
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : confirmPaymentSent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1D6E47),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: isLoading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'I Have Sent Payment',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Only press this button after sending the payment. Your confirmation will be sent to the admin for verification.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.blueGrey,
                fontSize: 11,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget commissionInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.blueGrey, fontSize: 13),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: Color(0xFF20382B),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget termsItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: Color(0xFF1D6E47),
            size: 19,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.blueGrey,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
