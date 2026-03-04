import 'package:flutter/material.dart';

class ParentDashboardTab extends StatelessWidget {
  final String parentName;
  final Function(int) onTabChange;

  const ParentDashboardTab({
    super.key,
    required this.parentName,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Header
          Text(
            'Welcome, $parentName!',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Here's an overview of Aaryan's progress.",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF6B7A99),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),

          // Student Profile Card
          Container(
            padding: const EdgeInsets.all(20),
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
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF1F5F9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    color: Color(0xFF64748B),
                    size: 36,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Aaryan',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1C2B4E),
                        ),
                      ),
                      const Text(
                        'Roll No: 001 • STU-200156',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7A99),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBF4FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Class 10-A',
                    style: TextStyle(
                      color: Color(0xFF004AAD),
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Stats Cards
          _buildRow([
            _buildStatCard(
              'ATTENDANCE',
              '96%',
              'EXCELLENT',
              Icons.check_circle_rounded,
              const Color(0xFF38A169),
              1,
            ),
            _buildStatCard(
              'GRADE',
              'A',
              'EXCELLENT',
              Icons.stars_rounded,
              const Color(0xFF3182CE),
              2,
            ),
          ]),
          const SizedBox(height: 12),
          _buildRow([
            _buildStatCard(
              'FEES',
              '₹12,500',
              'DUE: MAR 15',
              Icons.account_balance_wallet_rounded,
              const Color(0xFFDD6B20),
              5,
            ),
            _buildStatCard(
              'HOMEWORK',
              '2',
              '2 PENDING',
              Icons.edit_note_rounded,
              const Color(0xFF805AD5),
              4,
            ),
          ]),

          const SizedBox(height: 32),
          _buildSectionHeader('Recent Exam Results', 2),
          const SizedBox(height: 16),
          _buildResultsTable(),

          const SizedBox(height: 32),
          const Text(
            'Upcoming',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 16),
          _buildUpcomingItem(
            'Mid-Term Exams',
            'March 18 — March 25',
            const Color(0xFF1C2B4E),
          ),
          _buildUpcomingItem(
            'PT Meeting',
            'March 5, 10:00 AM',
            const Color(0xFFDD6B20),
          ),

          const SizedBox(height: 32),
          _buildSectionHeader('Homework Status', 4),
          const SizedBox(height: 16),
          _buildHomeworkItem(
            'Chapter 8 — Quadratic Equations',
            'Mathematics • Due: Feb 28',
            'Pending',
            const Color(0xFFDD6B20),
          ),
          _buildHomeworkItem(
            'Lab Report — Chemical Reactions',
            'Science • Due: Feb 27',
            'Submitted',
            const Color(0xFF38A169),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildRow(List<Widget> children) {
    return Row(
      children: children
          .map(
            (c) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: c,
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    String subValue,
    IconData icon,
    Color color,
    int index,
  ) {
    return GestureDetector(
      onTap: () => onTabChange(index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(16),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 16),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6B7A99),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1C2B4E),
              ),
            ),
            Text(
              subValue,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1C2B4E),
          ),
        ),
        TextButton(
          onPressed: () => onTabChange(index),
          child: const Text(
            'View All',
            style: TextStyle(
              color: Color(0xFF004AAD),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultsTable() {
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
        children: [
          _buildResultRow('Mathematics', '75/100', 'B+'),
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          _buildResultRow('Science', '90/100', 'A+'),
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          _buildResultRow('English', '88/100', 'A'),
        ],
      ),
    );
  }

  Widget _buildResultRow(String subject, String marks, String grade) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            subject,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          Text(
            marks,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFEBF4FF),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              grade,
              style: const TextStyle(
                color: Color(0xFF004AAD),
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingItem(String title, String date, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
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
      child: Row(
        children: [
          Container(
            width: 4,
            height: 30,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2B4E),
                ),
              ),
              Text(
                date,
                style: const TextStyle(fontSize: 12, color: Color(0xFF6B7A99)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHomeworkItem(
    String title,
    String details,
    String status,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                status,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            details,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7A99)),
          ),
        ],
      ),
    );
  }
}
