
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:real_estate_application/Models/chat_model.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current logged-in user's UID
  String get currentUserId => _auth.currentUser!.uid;

  // Generate the same chat ID for both users
  String getChatId(String otherUserId) {
    final ids = [currentUserId, otherUserId];
    ids.sort();

    return '${ids[0]}_${ids[1]}';
  }

  // Create a conversation if it does not already exist
  Future<String> createOrGetChat(String otherUserId) async {
    if (currentUserId == otherUserId) {
      throw Exception('You cannot chat with yourself.');
    }

    final chatId = getChatId(otherUserId);

    final chatRef = _firestore.collection('chats').doc(chatId);

    await chatRef.set({
      'participants': [currentUserId, otherUserId],
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    return chatId;
  }

  // Send a message
  Future<void> sendMessage({
    required String chatId,
    required String messageText,
  }) async {
    final text = messageText.trim();

    if (text.isEmpty) return;

    final messageRef = _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc();

    final batch = _firestore.batch();

    // Save message
    batch.set(messageRef, {
      'senderId': currentUserId,
      'messageText': text,
      'timestamp': FieldValue.serverTimestamp(),
    });

    // Update latest conversation information
    batch.set(
      _firestore.collection('chats').doc(chatId),
      {
        'lastMessage': text,
        'lastMessageTime': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );

    await batch.commit();
  }

  // Receive messages in real time
  Stream<List<MessageModel>> getMessages(String chatId) {
    return _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return MessageModel.fromMap(doc.data());
          }).toList();
        });
  }

  // Get another user's name from Firestore
  Future<String> getUserName(String userId) async {
    final userDoc =
        await _firestore.collection('users').doc(userId).get();

    if (!userDoc.exists) {
      return 'User';
    }

    return userDoc.data()?['name']?.toString() ?? 'User';
  }
}
