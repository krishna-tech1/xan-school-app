import 'package:flutter/material.dart';

class ReportsTab extends StatelessWidget {
  const ReportsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Summary Grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.3,
            children: [
              _buildSummaryCard(
                'Overall Avg.',
                '79%',
                Icons.access_time_filled_rounded,
                const Color(0xFFF6AD55).withOpacity(0.2),
                const Color(0xFFDD6B20),
                trend: '▲ 3% from last term',
              ),
              _buildSummaryCard(
                'Pass Rate',
                '5',
                Icons.trending_up_rounded,
                const Color(0xFFEBF8FF),
                const Color(0xFF3182CE),
                trend: '▲ 3%',
              ),
              _buildSummaryCard(
                'Total Students',
                '187',
                Icons.people_alt_rounded,
                const Color(0xFFFAF5FF),
                const Color(0xFF805AD5),
              ),
              _buildSummaryCard(
                'Avg. Attendance',
                '94%',
                Icons.fact_check_rounded,
                const Color(0xFFE6FFFA),
                const Color(0xFF38A169),
              ),
            ],
          ),

          const SizedBox(height: 32),
          const Text(
            'Class Performance Summary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 16),

          _buildClassPerformanceCard(
            '10 - A',
            '81% Pass Rate',
            '42',
            '95%',
            '95',
            '94%',
            progressColor: Colors.green,
          ),
          _buildClassPerformanceCard(
            '11 - B',
            '83% Pass Rate',
            '38',
            '85%',
            '96',
            '91%',
            progressColor: Colors.green,
          ),
          _buildClassPerformanceCard(
            '9 - C',
            '58% Pass Rate',
            '45',
            '91%',
            '91',
            '89%',
            progressColor: Colors.blueAccent,
          ),

          const SizedBox(height: 32),
          const Text(
            'Subject Analysis',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 16),

          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.zero,
              children: [
                _buildSubjectCard(
                  'Algebra',
                  '10 - A',
                  '80%',
                  '98',
                  '35',
                  '92%',
                ),
                _buildSubjectCard(
                  'Statistics',
                  '11 - B',
                  '75%',
                  '92',
                  '42',
                  '88%',
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color iconBg,
    Color iconColor, {
    String? trend,
  }) {
    return Container(
      padding: const EdgeInsets.all(12), // Reduced slightly to avoid tight fit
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
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(icon, color: iconColor, size: 14),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10, // Slightly smaller text
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6B7A99),
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22, // Adjusted size
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          if (trend != null) ...[
            const SizedBox(height: 2),
            Text(
              trend,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 9, // Slightly smaller
                color: Color(0xFF38A169),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildClassPerformanceCard(
    String className,
    String badge,
    String students,
    String avgScore,
    String topScore,
    String attendance, {
    required Color progressColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'CLASS',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFA0AEC0),
                      letterSpacing: 0.5,
                    ),
                  ),
                  Text(
                    className,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1C2B4E),
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: progressColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    color: progressColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetric('Students', students),
              _buildMetric(
                'Avg Score',
                avgScore,
                isValueBold: true,
                valueColor: progressColor,
              ),
              _buildMetric('Top Score', topScore),
              _buildMetric('Attendance', attendance),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(
    String label,
    String value, {
    bool isValueBold = false,
    Color? valueColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFFA0AEC0),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isValueBold ? FontWeight.bold : FontWeight.bold,
            color: valueColor ?? const Color(0xFF1C2B4E),
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectCard(
    String subject,
    String className,
    String avg,
    String high,
    String low,
    String pass,
  ) {
    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 16, bottom: 4),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                className,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFFA0AEC0),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          _buildSubjectRow('Average', avg, const Color(0xFF1C2B4E)),
          const SizedBox(height: 8),
          _buildSubjectRow('Highest', high, Colors.green),
          const SizedBox(height: 8),
          _buildSubjectRow('Lowest', low, Colors.redAccent),
          const SizedBox(height: 8),
          _buildSubjectRow('Pass Rate', pass, const Color(0xFF004AAD)),
        ],
      ),
    );
  }

  Widget _buildSubjectRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: Color(0xFF6B7A99)),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
