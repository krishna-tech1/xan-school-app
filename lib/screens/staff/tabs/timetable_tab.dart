import 'package:flutter/material.dart';

class TimetableTab extends StatefulWidget {
  const TimetableTab({super.key});

  @override
  State<TimetableTab> createState() => _TimetableTabState();
}

class _TimetableTabState extends State<TimetableTab> {
  String _selectedDay = 'Mon';
  final List<String> _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Print Button
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.print_rounded,
              size: 18,
              color: Colors.white,
            ),
            label: const Text(
              'Print',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF004AAD),
              minimumSize: const Size(double.infinity, 44),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
          ),
        ),

        // Day Selector
        SizedBox(
          height: 48, // Reduced height
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _days.length,
            itemBuilder: (context, index) {
              return _buildDayTab(_days[index]);
            },
          ),
        ),

        const SizedBox(height: 16),

        // Timeline
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildTimeSlot(
                '9:00 am',
                'Statistics',
                '11 - B',
                'Mr. Anil Sharma',
              ),
              const Divider(
                color: Color(0xFFEDF2F7),
                height: 40,
                thickness: 1,
                indent: 80,
              ),
              _buildEmptySlot('10:00 am', 'No classes scheduled'),

              _buildSeparator('BREAK (10:45 AM - 11:00 AM)'),

              _buildTimeSlot('11:00 am', 'Statistics', '11 - B', null),
              const SizedBox(height: 12),
              _buildTimeSlot('12:00 pm', 'Statistics', '11 - B', null),

              _buildSeparator('LUNCH (12:30 PM - 1:00 PM)'),

              _buildTimeSlot(
                '1:00 pm',
                'Substitute',
                '7 - A',
                null,
                isSubstitute: true,
              ),
              const SizedBox(height: 12),
              _buildTimeSlot('2:00 pm', 'Calculus', '12 - C', null),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDayTab(String day) {
    bool isSelected = _selectedDay == day;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDay = day;
        });
      },
      child: Container(
        width: 100, // Reduced width for more compact look
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF004AAD) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF004AAD)
                : const Color(0xFFF1F5F9),
            width: 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF004AAD).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSelected) ...[
              const Icon(
                Icons.check_rounded,
                color: Color(0xFF4ADE80), // Light green tick
                size: 18, // Reduced icon size
              ),
              const SizedBox(width: 4),
            ],
            Text(
              day,
              style: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF6B7A99),
                fontWeight: FontWeight.bold,
                fontSize: 14, // Reduced font size
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSlot(
    String time,
    String subject,
    String className,
    String? teacher, {
    bool isSubstitute = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            time,
            style: const TextStyle(
              color: Color(0xFF6B7A99),
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSubstitute ? const Color(0xFFFFF5F0) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSubstitute
                    ? const Color(0xFFFFEBDD)
                    : const Color(0xFFE2E8F0),
              ),
              boxShadow: isSubstitute
                  ? null
                  : [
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
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  className,
                  style: const TextStyle(
                    color: Color(0xFF6B7A99),
                    fontSize: 13,
                  ),
                ),
                if (teacher != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    teacher,
                    style: const TextStyle(
                      color: Color(0xFF6B7A99),
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptySlot(String time, String message) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: Text(
            time,
            style: const TextStyle(
              color: Color(0xFF6B7A99),
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFFA0AEC0),
                fontSize: 12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSeparator(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Row(
        children: [
          Expanded(child: Divider(color: const Color(0xFFE2E8F0))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Color(0xFFA0AEC0),
                letterSpacing: 0.5,
              ),
            ),
          ),
          Expanded(child: Divider(color: const Color(0xFFE2E8F0))),
        ],
      ),
    );
  }
}
