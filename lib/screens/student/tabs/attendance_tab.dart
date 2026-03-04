import 'package:flutter/material.dart';

class AttendanceTab extends StatelessWidget {
  const AttendanceTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with Report Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Attendance',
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
              _buildStatCard('WORKING DAYS', '22', const Color(0xFF1C2B4E)),
              _buildStatCard('PRESENT', '22', const Color(0xFF38A169)),
              _buildStatCard('ABSENT', '2', const Color(0xFFE53E3E)),
              _buildStatCard('PERCENTAGE', '91%', const Color(0xFF3182CE)),
            ],
          ),
          const SizedBox(height: 24),

          // Calendar Card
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
              children: [
                // Month Selector
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 16,
                        color: Color(0xFF64748B),
                      ),
                      onPressed: () {},
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'February 2026',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1C2B4E),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 16,
                        color: Color(0xFF64748B),
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Legend
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildLegendItem(
                      'HOLIDAY',
                      const Color(0xFF3182CE),
                      const Color(0xFFEBF8FF),
                      'H',
                    ),
                    _buildLegendItem(
                      'PRESENT',
                      const Color(0xFF38A169),
                      const Color(0xFFE6FFFA),
                      'P',
                    ),
                    _buildLegendItem(
                      'ABSENT',
                      const Color(0xFFE53E3E),
                      const Color(0xFFFFF5F5),
                      'A',
                    ),
                    _buildLegendItem(
                      'LATE',
                      const Color(0xFFDD6B20),
                      const Color(0xFFFFF9E5),
                      'L',
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Weekday Headers
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ['MON', 'TUE', 'WED', 'THU', 'PRI', 'SAT', 'SUN']
                      .map(
                        (d) => SizedBox(
                          width: 32,
                          child: Center(
                            child: Text(
                              d,
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFA0AEC0),
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 12),

                // Calendar Days (Partial grid as shown in screenshot)
                _buildCalendarRow([
                  null,
                  null,
                  null,
                  null,
                  null,
                  {
                    'day': '1',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '2',
                    'type': 'H',
                    'color': const Color(0xFF3182CE),
                    'bg': const Color(0xFFEBF8FF),
                  },
                ]),
                _buildCalendarRow([
                  {
                    'day': '3',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '4',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '5',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '6',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '7',
                    'type': 'A',
                    'color': const Color(0xFFE53E3E),
                    'bg': const Color(0xFFFFF5F5),
                  },
                  {
                    'day': '8',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '9',
                    'type': 'H',
                    'color': const Color(0xFF3182CE),
                    'bg': const Color(0xFFEBF8FF),
                  },
                ]),
                _buildCalendarRow([
                  {
                    'day': '10',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '11',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '12',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '13',
                    'type': 'A',
                    'color': const Color(0xFFE53E3E),
                    'bg': const Color(0xFFFFF5F5),
                  },
                  {
                    'day': '14',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '15',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '16',
                    'type': 'H',
                    'color': const Color(0xFF3182CE),
                    'bg': const Color(0xFFEBF8FF),
                  },
                ]),
                _buildCalendarRow([
                  {
                    'day': '17',
                    'type': 'L',
                    'color': const Color(0xFFDD6B20),
                    'bg': const Color(0xFFFFF9E5),
                  },
                  {
                    'day': '18',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '19',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '20',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '21',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '22',
                    'type': 'P',
                    'color': const Color(0xFF38A169),
                    'bg': const Color(0xFFE6FFFA),
                  },
                  {
                    'day': '23',
                    'type': 'H',
                    'color': const Color(0xFF3182CE),
                    'bg': const Color(0xFFEBF8FF),
                  },
                ]),
              ],
            ),
          ),

          const SizedBox(height: 32),
          const Text(
            'Late Arrival Records',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 16),

          // Late Record Card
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
                const Text(
                  'February 18, 2026',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Arrived at 9:30 AM (30 mins late)',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7A99),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        'Reason: ',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const Expanded(
                        child: Text(
                          'Went to hospital due to Fever',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF1C2B4E),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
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
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B7A99),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color, Color bg, String initial) {
    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
          child: Center(
            child: Text(
              initial,
              style: TextStyle(
                color: color,
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1C2B4E),
          ),
        ),
      ],
    );
  }

  Widget _buildCalendarRow(List<Map<String, dynamic>?> days) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: days.map((day) {
          if (day == null) return const SizedBox(width: 32, height: 42);
          return Column(
            children: [
              Text(
                day['day'],
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFA0AEC0),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: day['bg'],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    day['type'],
                    style: TextStyle(
                      color: day['color'],
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
