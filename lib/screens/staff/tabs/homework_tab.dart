import 'package:flutter/material.dart';

class HomeworkTab extends StatelessWidget {
  const HomeworkTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Summary Stats Row
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: _buildHomeworkSummaryCard(
                  '6',
                  'Total',
                  const Color(0xFF1C2B4E),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHomeworkSummaryCard(
                  '2',
                  'Active',
                  const Color(0xFF1C2B4E),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildHomeworkSummaryCard(
                  '3',
                  'Completed',
                  const Color(0xFF1C2B4E),
                ),
              ),
            ],
          ),
        ),

        // Create Homework Button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add_rounded, size: 20, color: Colors.white),
            label: const Text(
              'Create Homework',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF004AAD),
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
          ),
        ),

        const Padding(
          padding: EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'ASSIGNMENTS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6B7A99),
                letterSpacing: 0.8,
              ),
            ),
          ),
        ),

        // Assignments List
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildHomeworkCard(
                'Chapter 8 — Quadratic Equations Practice',
                'ACTIVE',
                'Class 10 - A • Mathematics',
                'Due Feb 27',
                '1 attachment',
                30,
                42,
                const Color(0xFFFDA661).withOpacity(0.15),
                const Color(0xFFE67E22),
              ),
              _buildHomeworkCard(
                'Statistics Worksheet Set 4',
                'COMPLETED',
                'Class 11 - B • Statistics',
                'Due Mar 1',
                '1 attachment',
                42,
                42,
                const Color(0xFFC6F6D5),
                const Color(0xFF38A169),
              ),
              _buildHomeworkCard(
                'Chapter 7 — Geometry Theorems',
                'GRADED',
                'Class 10 - A • Mathematics',
                'Due Feb 20',
                '1 attachment',
                28,
                42,
                const Color(0xFFEBF8FF),
                const Color(0xFF3182CE),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHomeworkSummaryCard(String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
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
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF6B7A99),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeworkCard(
    String title,
    String status,
    String details,
    String dueDate,
    String attachment,
    int submitted,
    int total,
    Color statusBg,
    Color statusColor,
  ) {
    double progress = submitted / total;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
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
                  color: statusBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.menu_book_rounded,
                size: 16,
                color: Color(0xFF6B7A99),
              ),
              const SizedBox(width: 8),
              Text(
                details,
                style: const TextStyle(
                  color: Color(0xFF6B7A99),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.access_time_rounded,
                size: 16,
                color: Color(0xFF6B7A99),
              ),
              const SizedBox(width: 8),
              Text(
                dueDate,
                style: const TextStyle(color: Color(0xFF6B7A99), fontSize: 13),
              ),
              const SizedBox(width: 16),
              const Icon(
                Icons.description_outlined,
                size: 16,
                color: Color(0xFF6B7A99),
              ),
              const SizedBox(width: 8),
              Text(
                attachment,
                style: const TextStyle(color: Color(0xFF6B7A99), fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Submissions',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7A99),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '$submitted/$total',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF1C2B4E),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFEDF2F7),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF004AAD),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7FAFC),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFEDF2F7)),
                ),
                child: const Icon(
                  Icons.chat_bubble_outline_rounded,
                  color: Color(0xFF2D3748),
                  size: 18,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
