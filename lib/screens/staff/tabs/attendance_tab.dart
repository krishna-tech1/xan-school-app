import 'package:flutter/material.dart';
import 'common_widgets.dart';

class AttendanceTab extends StatefulWidget {
  const AttendanceTab({super.key});

  @override
  State<AttendanceTab> createState() => _AttendanceTabState();
}

class _AttendanceTabState extends State<AttendanceTab> {
  // Mock data for students with their current attendance status
  final List<Map<String, dynamic>> _students = [
    {'id': '001', 'name': 'Aaryan', 'status': 'LATE', 'activeIndex': 2},
    {
      'id': '002',
      'name': 'Ananya Singh',
      'status': 'HALF DAY',
      'activeIndex': 3,
    },
    {'id': '003', 'name': 'Diya Sharma', 'status': 'PRESENT', 'activeIndex': 0},
    {'id': '004', 'name': 'Ishaan Gupta', 'status': 'ABSENT', 'activeIndex': 1},
    {'id': '005', 'name': 'Manav Joshi', 'status': 'PRESENT', 'activeIndex': 0},
  ];

  void _updateStatus(int studentIndex, int statusIndex) {
    setState(() {
      String newStatus = '';
      switch (statusIndex) {
        case 0:
          newStatus = 'PRESENT';
          break;
        case 1:
          newStatus = 'ABSENT';
          break;
        case 2:
          newStatus = 'LATE';
          break;
        case 3:
          newStatus = 'HALF DAY';
          break;
      }
      _students[studentIndex]['status'] = newStatus;
      _students[studentIndex]['activeIndex'] = statusIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Class Selection and Save
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: 'Class 10 - A',
                        items: ['Class 10 - A', 'Class 11 - C', 'Class 12 - B']
                            .map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(
                                  value,
                                  style: const TextStyle(
                                    color: Color(0xFF1C2B4E),
                                    fontSize: 14,
                                  ),
                                ),
                              );
                            })
                            .toList(),
                        onChanged: (_) {},
                        icon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Color(0xFF6B7A99),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.save_rounded,
                    size: 18,
                    color: Colors.white,
                  ),
                  label: const Text(
                    'Save',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF004AAD),
                    minimumSize: const Size(120, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                ),
              ],
            ),
          ),

          // Attendance Stats
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: buildStatCard(
                        '32',
                        'Total',
                        const Color(0xFF1C2B4E),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: buildStatCard(
                        '29',
                        'Present',
                        const Color(0xFF38A169),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: buildStatCard(
                        '2',
                        'Absent',
                        const Color(0xFFE53E3E),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: buildStatCard(
                        '1',
                        'Late',
                        const Color(0xFFD69E2E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Date selector and Mark all present
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.keyboard_arrow_left_rounded,
                      color: Color(0xFF6B7A99),
                      size: 24,
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'February 2026',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1C2B4E),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.keyboard_arrow_right_rounded,
                      color: Color(0xFF6B7A99),
                      size: 24,
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FFF4),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        for (var student in _students) {
                          student['status'] = 'PRESENT';
                          student['activeIndex'] = 0;
                        }
                      });
                    },
                    child: Row(
                      children: const [
                        Icon(
                          Icons.check_rounded,
                          color: Color(0xFF38A169),
                          size: 16,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Mark All Present',
                          style: TextStyle(
                            color: Color(0xFF38A169),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Student List
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: List.generate(_students.length, (index) {
                final student = _students[index];
                return _buildStudentAttendanceItem(
                  index,
                  student['id'],
                  student['name'],
                  student['status'],
                  student['activeIndex'],
                );
              }),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStudentAttendanceItem(
    int studentIndex,
    String id,
    String name,
    String status,
    int activeIndex,
  ) {
    Color statusColor;
    Color tagBg;

    switch (status) {
      case 'PRESENT':
        statusColor = const Color(0xFF38A169);
        tagBg = const Color(0xFFC6F6D5);
        break;
      case 'ABSENT':
        statusColor = const Color(0xFFE53E3E);
        tagBg = const Color(0xFFFFF5F5);
        break;
      case 'LATE':
        statusColor = const Color(0xFFED8936);
        tagBg = const Color(0xFFFFEBDD);
        break;
      case 'HALF DAY':
        statusColor = const Color(0xFF3182CE);
        tagBg = const Color(0xFFEBF8FF);
        break;
      default:
        statusColor = const Color(0xFF6B7A99);
        tagBg = const Color(0xFFF1F5F9);
    }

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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    id,
                    style: const TextStyle(
                      color: Color(0xFFA0AEC0),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    name,
                    style: const TextStyle(
                      color: Color(0xFF1C2B4E),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: tagBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFFF1F5F9), height: 1),
          const SizedBox(height: 16),
          Row(
            children: [
              _statusIconBox(
                studentIndex,
                0,
                Icons.check_rounded,
                activeIndex == 0,
                const Color(0xFF38A169),
              ),
              const SizedBox(width: 12),
              _statusIconBox(
                studentIndex,
                1,
                Icons.close_rounded,
                activeIndex == 1,
                const Color(0xFFE53E3E),
              ),
              const SizedBox(width: 12),
              _statusIconBox(
                studentIndex,
                2,
                Icons.access_time_rounded,
                activeIndex == 2,
                const Color(0xFFED8936),
              ),
              const SizedBox(width: 12),
              _statusIconBox(
                studentIndex,
                3,
                Icons.published_with_changes_rounded,
                activeIndex == 3,
                const Color(0xFF3182CE),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusIconBox(
    int studentIndex,
    int statusIndex,
    IconData icon,
    bool isActive,
    Color color,
  ) {
    return InkWell(
      onTap: () => _updateStatus(studentIndex, statusIndex),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: isActive ? color : const Color(0xFFF7FAFC),
          borderRadius: BorderRadius.circular(10),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Icon(
          icon,
          size: 20,
          color: isActive
              ? Colors.white
              : const Color(0xFFA0AEC0).withOpacity(0.8),
        ),
      ),
    );
  }
}
