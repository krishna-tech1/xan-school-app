import 'package:flutter/material.dart';

class DashboardTab extends StatelessWidget {
  final String userName;
  const DashboardTab({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting Header
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Morning,',
                style: TextStyle(
                  fontSize: 14,
                  color: const Color(0xFF6B7A99).withOpacity(0.8),
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                userName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2B4E),
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Stat Grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _buildStatCard(
                'CLASSES',
                '5',
                Icons.school_rounded,
                const Color(0xFF004AAD),
                subtitle: '1 substitution',
                subtitleColor: Colors.redAccent,
              ),
              _buildStatCard(
                'STUDENTS',
                '187',
                Icons.people_alt_rounded,
                const Color(0xFF004AAD),
              ),
              _buildStatCard(
                'ATTENDANCE',
                '94%',
                Icons.assignment_turned_in_rounded,
                Colors.green,
                subtitle: '+2% vs last week',
                subtitleColor: Colors.green,
              ),
              _buildStatCard(
                'TASKS',
                '4',
                Icons.access_time_rounded,
                Colors.orange,
                subtitle: '1 Due Mar 1',
                subtitleColor: Colors.redAccent,
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Today's Schedule
          _buildSectionHeader('Today\'s Schedule', showViewAll: true),
          const SizedBox(height: 12),
          _buildScheduleItem('8:00 am', 'Mathematics', '10 - A'),
          _buildScheduleItem('10:00 am', 'Statistics', '11 - C'),
          _buildScheduleItem('1:00 pm', 'Calculus', '12 - B'),

          const SizedBox(height: 32),

          // Pending Works
          _buildSectionHeader('Pending Works'),
          const SizedBox(height: 12),
          _buildPendingWorkItem(
            'Grade 10-A Math Test Papers',
            'Due: Today',
            Colors.redAccent,
          ),
          _buildPendingWorkItem(
            'Upload homework for 9-C',
            'Due: Today',
            Colors.redAccent,
          ),
          _buildPendingWorkItem(
            'Submit 11-A attendance correction',
            'Due: Tomorrow',
            Colors.orange,
          ),

          const SizedBox(height: 32),

          // Announcements
          _buildSectionHeader(
            'Announcements',
            showViewAll: true,
            viewAllText: 'See All',
          ),
          const SizedBox(height: 12),
          _buildAnnouncementItem(
            'Parent-Teacher Meeting on March 6th',
            '2 hours ago',
            'WARNING',
            Colors.orange,
          ),
          _buildAnnouncementItem(
            'Annual Sports Day — Volunteers Needed',
            '5 hours ago',
            'INFO',
            Colors.lightBlue,
          ),
          _buildAnnouncementItem(
            'Mid-term exam schedule released',
            '1 day ago',
            'WARNING',
            Colors.orange,
          ),

          const SizedBox(height: 32),

          // Performance Snapshot
          _buildSectionHeader('Performance Snapshot'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.6,
            children: [
              _buildPerformanceCard('AVG. SCORE', '78%', '▲ 5%', Colors.green),
              _buildPerformanceCard('PASS RATE', '89%', '▲ 1%', Colors.green),
              _buildPerformanceCard(
                'ATTENDANCE AVG.',
                '94%',
                '▲ 2%',
                Colors.green,
              ),
              _buildPerformanceCard(
                'HOMEWORK COMP.',
                '79%',
                '▼ 3%',
                Colors.redAccent,
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    String title, {
    bool showViewAll = false,
    String viewAllText = 'View All',
  }) {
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
        if (showViewAll)
          TextButton(
            onPressed: () {},
            child: Text(
              viewAllText,
              style: const TextStyle(
                color: Color(0xFF004AAD),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color, {
    String? subtitle,
    Color? subtitleColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 6),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6B7A99),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 9,
                color: subtitleColor ?? Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildScheduleItem(String time, String subject, String className) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                time,
                style: const TextStyle(fontSize: 10, color: Color(0xFF6B7A99)),
              ),
              const SizedBox(height: 2),
              Text(
                subject,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF1C2B4E),
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              className,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF004AAD),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingWorkItem(String title, String deadline, Color dotColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  deadline,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6B7A99),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementItem(
    String title,
    String time,
    String tag,
    Color tagColor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6B7A99),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: tagColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              tag,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: tagColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceCard(
    String title,
    String value,
    String percent,
    Color percentColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B7A99),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                Icons.query_stats_rounded,
                size: 12,
                color: percentColor.withOpacity(0.7),
              ),
              const SizedBox(width: 4),
              Text(
                percent,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: percentColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
        ],
      ),
    );
  }
}
