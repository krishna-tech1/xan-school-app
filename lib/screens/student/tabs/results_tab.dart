import 'package:flutter/material.dart';

class ResultsTab extends StatelessWidget {
  const ResultsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with Download Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Results',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2B4E),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.download_rounded,
                  size: 16,
                  color: Colors.white,
                ),
                label: const Text(
                  'Report',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF004AAD),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
              ),
            ],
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
              _buildSummaryCard(
                '87%',
                'AVERAGE SCORE',
                const Color(0xFF1C2B4E),
              ),
              _buildSummaryCard('A', 'OVERALL GRADE', const Color(0xFF38A169)),
              _buildSummaryCard('5 th', 'CLASS RANK', const Color(0xFF1C2B4E)),
              _buildSummaryCard('6', 'SUBJECTS', const Color(0xFF1C2B4E)),
            ],
          ),
          const SizedBox(height: 24),

          // Subject-wise Results Section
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.description_rounded,
                      color: const Color(0xFF64748B).withOpacity(0.5),
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Subject-wise Results',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1C2B4E),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildSubjectResultItem(
                  'Mathematics',
                  'Ms. Sarah Khan',
                  'A+',
                  '95/100',
                  '85/100',
                  '"Excellent progress in algebra."',
                ),
                const Divider(height: 32, color: Color(0xFFF1F5F9)),
                _buildSubjectResultItem(
                  'Science',
                  'Johnsen',
                  'A+',
                  '90/100',
                  '90/100',
                  '"Good lab work. Needs improvement in theory."',
                ),
                const Divider(height: 32, color: Color(0xFFF1F5F9)),
                _buildSubjectResultItem(
                  'English',
                  'Maddison',
                  'A',
                  '88/100',
                  '98/100',
                  '"Writing skills improving steadily."',
                ),
                const Divider(height: 32, color: Color(0xFFF1F5F9)),
                _buildSubjectResultItem(
                  'Hindi',
                  'Anbu',
                  'B+',
                  '75/100',
                  '75/100',
                  '"Need improvement to form sentence correctly."',
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),
          const Text(
            'Performance Trend',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 16),

          // Performance Trend Grid
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.1,
            children: [
              _buildTrendCard('MATH', '90%', '+3', Colors.green),
              _buildTrendCard('SCIENCE', '89%', '+3', Colors.green),
              _buildTrendCard('ENGLISH', '90%', '+2', Colors.green),
              _buildTrendCard('HINDI', '79%', '-4', Colors.redAccent),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String value, String label, Color color) {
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
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B7A99),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectResultItem(
    String subject,
    String teacher,
    String grade,
    String u1Marks,
    String u2Marks,
    String comment,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                Text(
                  teacher,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFFA0AEC0),
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFEBF4FF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                grade,
                style: const TextStyle(
                  color: Color(0xFF004AAD),
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildMarksBox('U1 Marks', u1Marks)),
            const SizedBox(width: 12),
            Expanded(child: _buildMarksBox('U2 Marks', u2Marks)),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          comment,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF1C2B4E),
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildMarksBox(String label, String marks) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFFA0AEC0),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            marks,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendCard(
    String subject,
    String percentage,
    String trend,
    Color color,
  ) {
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
          Text(
            subject,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B7A99),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                trend.startsWith('+')
                    ? Icons.trending_up_rounded
                    : Icons.trending_down_rounded,
                color: color,
                size: 14,
              ),
              const SizedBox(width: 4),
              Text(
                trend,
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            percentage,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
        ],
      ),
    );
  }
}
