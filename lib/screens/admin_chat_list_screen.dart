import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/screens/chat_screen.dart';
import 'package:flutter/material.dart';

class AdminChatListScreen extends StatelessWidget {
  const AdminChatListScreen({super.key});

  Widget _buildUnreadBadge(int count) {
    // Simple badge to avoid relying on platform-specific Badge widget availability
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFD4AF37),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$count',
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Active Chats'),
        backgroundColor: const Color(0xFF4C1D95),
        elevation: 4,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFFBF7), Color(0xFF4C1D95)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('chats')
              .orderBy('lastMessageAt', descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error: ${snapshot.error} \n\n (Have you created the Firestore Index?)',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF4C1D95)),
                ),
              );
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(
                child: Text(
                  'No active chats.',
                  style: TextStyle(fontSize: 18, color: Color(0xFF4C1D95)),
                ),
              );
            }

            final chatDocs = snapshot.data!.docs;
            return ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: chatDocs.length,
              itemBuilder: (context, index) {
                final chatDoc = chatDocs[index];
                final chatData = chatDoc.data() as Map<String, dynamic>;

                final String userId = chatDoc.id;
                final String userEmail = (chatData['userEmail'] as String?) ?? 'User ID: $userId';
                final String lastMessage = (chatData['lastMessage'] as String?) ?? '...';

                final int unreadCount = (chatData['unreadByAdminCount'] ?? 0) as int;

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  color: Colors.white,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFD4AF37),
                      child: const Icon(Icons.local_florist, color: Colors.white),
                    ),
                    title: Text(
                      userEmail,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4C1D95),
                      ),
                    ),
                    subtitle: Text(
                      lastMessage,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: const Color(0xFF4C1D95).withValues(alpha: 0.7)),
                    ),
                    trailing: unreadCount > 0
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildUnreadBadge(unreadCount),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward_ios, color: Color(0xFFD4AF37)),
                            ],
                          )
                        : const Icon(Icons.arrow_forward_ios, color: Color(0xFFD4AF37)),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => ChatScreen(
                            chatRoomId: userId,
                            userName: userEmail,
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
      ),
    );
  }
}
