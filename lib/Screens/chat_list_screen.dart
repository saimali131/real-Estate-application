import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:real_estate_application/Screens/chat_screen.dart';
import 'package:real_estate_application/Screens/chat_service.dart';

class ChatListScreen extends StatelessWidget {
  ChatListScreen({super.key});

  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;
  final ChatService chatService = ChatService();

  final Color green = const Color(0xFF1D6E47);
  final Color darkGreen = const Color(0xFF20382B);

  @override
  Widget build(BuildContext context) {
    final currentUserId = auth.currentUser?.uid;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),

      appBar: AppBar(
        title: const Text(
          'Chats',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF20382B),
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: darkGreen,
        elevation: 1,
      ),

      body: currentUserId == null
          ? const Center(child: Text('Please login first.'))
          : StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: firestore
                  .collection('chats')
                  .where('participants', arrayContains: currentUserId)
                  .snapshots(),

              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Center(child: Text('Unable to load chats.'));
                }

                final chats = snapshot.data?.docs ?? [];

                if (chats.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.chat_bubble_outline,
                          size: 65,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'No Chats Yet',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Start a conversation with a property owner.',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                // Sort chats by latest message time.
                final sortedChats = [...chats];

                sortedChats.sort((a, b) {
                  final aTime = a.data()['lastMessageTime'];
                  final bTime = b.data()['lastMessageTime'];

                  final aDate = aTime is Timestamp
                      ? aTime.millisecondsSinceEpoch
                      : 0;

                  final bDate = bTime is Timestamp
                      ? bTime.millisecondsSinceEpoch
                      : 0;

                  return bDate.compareTo(aDate);
                });

                return ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: sortedChats.length,

                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),

                  itemBuilder: (context, index) {
                    final chatDoc = sortedChats[index];
                    final chatData = chatDoc.data();

                    final participants = List<String>.from(
                      chatData['participants'] ?? [],
                    );

                    final otherUserId = participants.firstWhere(
                      (id) => id != currentUserId,
                      orElse: () => '',
                    );

                    if (otherUserId.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    final lastMessage =
                        chatData['lastMessage']?.toString() ??
                        'Start a conversation';

                    return Card(
                      color: Colors.white,
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),

                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 8,
                        ),

                        leading: CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color(0xFFE8F2EC),
                          child: Icon(Icons.person, color: green, size: 27),
                        ),

                        title: FutureBuilder<String>(
                          future: chatService.getUserName(otherUserId),

                          builder: (context, nameSnapshot) {
                            return Text(
                              nameSnapshot.data ?? 'Loading...',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: darkGreen,
                              ),
                            );
                          },
                        ),

                        subtitle: Text(
                          lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),

                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Colors.grey,
                        ),

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ChatScreen(
                                chatId: chatDoc.id,
                                otherUserId: otherUserId,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
