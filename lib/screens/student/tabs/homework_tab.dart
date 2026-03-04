import 'package:flutter/material.dart';

class HomeworkTab extends StatelessWidget {
  const HomeworkTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Text(
            'Homework',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 24),

          // Overview Grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.6,
            children: [
              _buildSummaryCard('6', 'TOTAL', null),
              _buildSummaryCard('2', 'SUBMITTED', const Color(0xFF3182CE)),
              _buildSummaryCard('2', 'PENDING', const Color(0xFFE53E3E)),
              _buildSummaryCard('2', 'GRADING', const Color(0xFF38A169)),
            ],
          ),
          const SizedBox(height: 32),

          // Homework Items
          _buildHomeworkCard(
            title: 'Chapter 8 — Quadratic Equations Practice',
            subject: 'Mathematics',
            date: 'Due 27 Feb (3 days left)',
            status: 'PENDING',
            statusColor: const Color(0xFFDD6B20),
            attachments: 1,
            viewTask: true,
          ),
          const SizedBox(height: 16),
          _buildHomeworkCard(
            title: 'Lab Report — Chemical Reactions',
            subject: 'Science',
            date: 'Due 26 Feb (1 day left)',
            status: 'SUBMITTED',
            statusColor: const Color(0xFF3182CE),
            attachments: 2,
            feedback:
                'Good observations. Improve conclusion section for the next report.',
            viewTask: true,
          ),
          const SizedBox(height: 16),
          _buildHomeworkCard(
            title: 'Chapter 5 Comprehension Questions',
            subject: 'Hindi',
            date: 'Due 22 Feb',
            status: 'GRADING',
            statusColor: const Color(0xFF38A169),
            attachments: 1,
            feedback:
                'You are improving on sentence formation day by day. Keep going.',
            viewTask: true,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String value, String label, Color? dotColor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (dotColor != null) ...[
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Text(
                value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2B4E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Color(0xFFA0AEC0),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeworkCard({
    required String title,
    required String subject,
    required String date,
    required String status,
    required Color statusColor,
    required int attachments,
    String? feedback,
    bool viewTask = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1C2B4E),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.layers_outlined,
                      color: const Color(0xFF64748B),
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      subject,
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      color: const Color(0xFF64748B),
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      date,
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.link,
                          color: Color(0xFF004AAD),
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$attachments attachment${attachments > 1 ? 's' : ''}',
                          style: const TextStyle(
                            color: Color(0xFF004AAD),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    if (viewTask)
                      InkWell(
                        onTap: () {},
                        child: const Row(
                          children: [
                            Text(
                              'VIEW TASK',
                              style: TextStyle(
                                color: Color(0xFF1C2B4E),
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: Color(0xFF1C2B4E),
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (feedback != null) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFFF1F5F9),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TEACHER FEEDBACK',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFA0AEC0),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    feedback,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF1C2B4E),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
