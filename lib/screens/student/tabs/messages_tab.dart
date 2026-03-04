import 'package:flutter/material.dart';
import '../../staff/chat_screen.dart';

class ParentMessagesTab extends StatelessWidget {
  const ParentMessagesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search Bar
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search chats...',
                hintStyle: TextStyle(color: Color(0xFFA0AEC0), fontSize: 14),
                border: InputBorder.none,
                icon: Icon(Icons.search_rounded, color: Color(0xFFA0AEC0)),
              ),
            ),
          ),
        ),

        // Chat List
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              _buildChatItem(
                context,
                'Mrs. Priya Das',
                'Class Teacher (10-A)',
                'Aaryan has shown great improvement in English.',
                '10:45 AM',
                2,
              ),
              _buildChatItem(
                context,
                'Mr. Anil Sharma',
                'Social Studies Teacher',
                'Please check the project guidelines sent today.',
                'Yesterday',
                0,
              ),
              _buildChatItem(
                context,
                'Mr. Rajiv Menon',
                'Science Teacher',
                'Lab report for Chapter 4 is due on Friday.',
                'Yesterday',
                1,
              ),
              _buildChatItem(
                context,
                'School Admin',
                'Office Administration',
                'The fee receipt for Q3 has been generated.',
                'Feb 25',
                0,
              ),
              _buildChatItem(
                context,
                'Mrs. Sunita Yadav',
                'Hindi Teacher',
                'Homework submission deadline extended.',
                'Feb 24',
                0,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChatItem(
    BuildContext context,
    String name,
    String subtitle,
    String lastMessage,
    String time,
    int unreadCount,
  ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(name: name, subtitle: subtitle),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: const Color(0xFFEDF2F7),
                  child: Text(
                    name[0],
                    style: const TextStyle(
                      color: Color(0xFF004AAD),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                if (unreadCount > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1C2B4E),
                        ),
                      ),
                      Text(
                        time,
                        style: TextStyle(
                          fontSize: 12,
                          color: unreadCount > 0
                              ? const Color(0xFF004AAD)
                              : const Color(0xFFA0AEC0),
                          fontWeight: unreadCount > 0
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF6B7A99),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: unreadCount > 0
                                ? const Color(0xFF1C2B4E)
                                : const Color(0xFF6B7A99),
                            fontWeight: unreadCount > 0
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (unreadCount > 0)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Color(0xFF004AAD),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            unreadCount.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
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
      ),
    );
  }
}
