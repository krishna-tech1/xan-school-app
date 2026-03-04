import 'package:flutter/material.dart';

class ParentTimetableTab extends StatefulWidget {
  const ParentTimetableTab({super.key});

  @override
  State<ParentTimetableTab> createState() => _ParentTimetableTabState();
}

class _ParentTimetableTabState extends State<ParentTimetableTab> {
  String selectedDay = 'Mon';
  final List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'];

  final Map<String, List<Map<String, dynamic>>> scheduleData = {
    'Mon': [
      {'time': '9:00 AM', 'subject': 'Social', 'teacher': 'Mr. Anil Sharma'},
      {'time': '10:00 AM', 'subject': 'English', 'teacher': 'Ms. Priya Das'},
      {'type': 'break', 'label': 'BREAK (10:45 - 11:00 AM)'},
      {'time': '11:00 AM', 'subject': 'Science', 'teacher': 'Mr. Rajiv Menon'},
      {'time': '12:00 PM', 'subject': 'Hindi', 'teacher': 'Mrs. Sunita Yadav'},
      {'type': 'break', 'label': 'LUNCH (12:30 - 1:00 PM)'},
      {'time': '1:00 PM', 'subject': 'Computer', 'teacher': 'Ms. Neha'},
      {'time': '2:00 PM', 'subject': 'P E T', 'teacher': 'Mr. Rajiv Menon'},
    ],
    // Placeholders for other days
    'Tue': [
      {'time': '9:00 AM', 'subject': 'Mathematics', 'teacher': 'Mr. Kumar'},
    ],
    'Wed': [
      {'time': '9:00 AM', 'subject': 'Science', 'teacher': 'Mr. Menon'},
    ],
    'Thu': [
      {'time': '9:00 AM', 'subject': 'History', 'teacher': 'Ms. Sharma'},
    ],
    'Fri': [
      {'time': '9:00 AM', 'subject': 'Art', 'teacher': 'Mr. Das'},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Timetable',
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
                  'PDF',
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
        ),

        // Day Selector
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: days.length,
            itemBuilder: (context, index) {
              bool isSelected = selectedDay == days[index];
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: InkWell(
                  onTap: () => setState(() => selectedDay = days[index]),
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    width: 75,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF004AAD)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        if (!isSelected)
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        days[index],
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF64748B),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 24),

        // Schedule List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: scheduleData[selectedDay]?.length ?? 0,
            itemBuilder: (context, index) {
              final item = scheduleData[selectedDay]![index];

              if (item.containsKey('type') && item['type'] == 'break') {
                return _buildBreakIndicator(item['label']);
              }

              return _buildPeriodCard(
                item['time'],
                item['subject'],
                item['teacher'],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPeriodCard(String time, String subject, String teacher) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70,
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              time,
              style: const TextStyle(
                color: Color(0xFFA0AEC0),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Container(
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
                  Text(
                    subject,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1C2B4E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    teacher,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7A99),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakIndicator(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Row(
        children: [
          const Expanded(child: Divider(color: Color(0xFFE2E8F0))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Color(0xFFA0AEC0),
                letterSpacing: 1.2,
              ),
            ),
          ),
          const Expanded(child: Divider(color: Color(0xFFE2E8F0))),
        ],
      ),
    );
  }
}
