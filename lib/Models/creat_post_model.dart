
import 'package:cloud_firestore/cloud_firestore.dart';

class PropertyModel {
  final String title;
  final String description;
  final String location;
  final String price;
  final String category;
  final String status;
  final String userId;

  PropertyModel({
    required this.title,
    required this.description,
    required this.location,
    required this.price,
    required this.category,
    required this.status,
    required this.userId,
  });

  // Flutter to Firebase
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'location': location,
      'price': price,
      'category': category,
      'status': status,
      'userId': userId,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  // Firebase to Flutter
  factory PropertyModel.fromMap(Map<String, dynamic> map) {
    return PropertyModel(
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      location: map['location'] ?? '',
      price: map['price'] ?? '',
      category: map['category'] ?? '',
      status: map['status'] ?? 'available',
      userId: map['userId'] ?? '',
    );
  }
}
