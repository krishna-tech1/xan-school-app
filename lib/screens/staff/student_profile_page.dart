import 'package:flutter/material.dart';

class StudentProfilePage extends StatelessWidget {
  final String name;
  final String rollNo;
  final String className;
  final String attendance;
  final String score;
  final String behavior;

  const StudentProfilePage({
    super.key,
    required this.name,
    required this.rollNo,
    required this.className,
    required this.attendance,
    required this.score,
    required this.behavior,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Student Profile',
          style: TextStyle(
            color: Color(0xFF1C2B4E),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF1C2B4E),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDF2F7),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFE2E8F0),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 60,
                      color: Color(0xFFA0AEC0),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1C2B4E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Roll No $rollNo • $className',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7A99),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Info Cards
                  _buildInfoCard(
                    Icons.calendar_today_rounded,
                    'Attendance',
                    attendance,
                    const Color(0xFF004AAD),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(
                    Icons.trending_up_rounded,
                    'Average Score',
                    score,
                    const Color(0xFF004AAD),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(
                    Icons.person_outline_rounded,
                    'Behavior',
                    behavior,
                    behavior == 'Excellent' ? Colors.green : Colors.blue,
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(
                    Icons.description_outlined,
                    'Exams Taken',
                    '4 out of 4',
                    const Color(0xFF1C2B4E),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Message Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.chat_bubble_rounded,
                  color: Colors.white,
                ),
                label: const Text(
                  'Message Parent',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF004AAD),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    IconData icon,
    String label,
    String value,
    Color iconColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDF2F7)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4),
              ],
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7A99),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: label == 'Behavior'
                      ? iconColor
                      : const Color(0xFF1C2B4E),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
