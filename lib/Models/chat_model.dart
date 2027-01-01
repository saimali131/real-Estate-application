import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel {
  final String senderId;
  final String messageText;
  final Timestamp timestamp;

  MessageModel({
    required this.senderId,
    required this.messageText,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'messageText': messageText,
      'timestamp': timestamp,
    };
  }

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      senderId: map['senderId'] ?? '',
      messageText: map['messageText'] ?? '',
      timestamp: map['timestamp'] ?? Timestamp.now(),
    );
  }
}
