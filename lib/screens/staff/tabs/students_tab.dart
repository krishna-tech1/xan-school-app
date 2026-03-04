import 'package:flutter/material.dart';

class StudentsTab extends StatefulWidget {
  const StudentsTab({super.key});

  @override
  State<StudentsTab> createState() => _StudentsTabState();
}

class _StudentsTabState extends State<StudentsTab> {
  Map<String, dynamic>? _selectedStudent;

  @override
  Widget build(BuildContext context) {
    if (_selectedStudent != null) {
      return _buildProfileView();
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Student Performance',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2B4E),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: Color(0xFF004AAD),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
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
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(
                          'ROLL',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFA0AEC0),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          'NAME',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFA0AEC0),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            'ATT.',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFA0AEC0),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            'SCORE',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFA0AEC0),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Center(
                          child: Text(
                            'BEHAVIOR',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFA0AEC0),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: Color(0xFFF1F5F9)),
                _buildStudentRow(
                  '003',
                  'Deepak',
                  '96%',
                  '91%',
                  'Excellent',
                  const Color(0xFF38A169),
                  const Color(0xFFC6F6D5),
                  isLast: false,
                ),
                _buildStudentRow(
                  '001',
                  'Aaryan',
                  '92%',
                  '95%',
                  'Excellent',
                  const Color(0xFF38A169),
                  const Color(0xFFC6F6D5),
                  isLast: false,
                ),
                _buildStudentRow(
                  '002',
                  'Ananya S.',
                  '82%',
                  '85%',
                  'Good',
                  const Color(0xFF3182CE),
                  const Color(0xFFEBF8FF),
                  isLast: false,
                ),
                _buildStudentRow(
                  '004',
                  'Ishaan G.',
                  '88%',
                  '81%',
                  'Excellent',
                  const Color(0xFF38A169),
                  const Color(0xFFC6F6D5),
                  isLast: false,
                ),
                _buildStudentRow(
                  '005',
                  'Rahul V.',
                  '81%',
                  '85%',
                  'Average',
                  const Color(0xFFE67E22),
                  const Color(0xFFFEF3E7),
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildProfileView() {
    final student = _selectedStudent!;
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Internal Header to go back
            Row(
              children: [
                IconButton(
                  onPressed: () => setState(() => _selectedStudent = null),
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                const Text(
                  'Student Profile',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDF2F7),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFE2E8F0),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 60,
                      color: Color(0xFFA0AEC0),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    student['name'],
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1C2B4E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Roll No ${student['roll']} • Class 10 - A',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7A99),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Info Cards
                  _buildProfileInfoCard(
                    Icons.calendar_today_rounded,
                    'Attendance',
                    student['attendance'],
                    const Color(0xFF004AAD),
                  ),
                  const SizedBox(height: 16),
                  _buildProfileInfoCard(
                    Icons.trending_up_rounded,
                    'Average Score',
                    student['score'],
                    const Color(0xFF004AAD),
                  ),
                  const SizedBox(height: 16),
                  _buildProfileInfoCard(
                    Icons.person_outline_rounded,
                    'Behavior',
                    student['status'],
                    student['status'] == 'Excellent'
                        ? Colors.green
                        : Colors.blue,
                  ),
                  const SizedBox(height: 16),
                  _buildProfileInfoCard(
                    Icons.description_outlined,
                    'Exams Taken',
                    '4 out of 4',
                    const Color(0xFF1C2B4E),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Message Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.chat_bubble_rounded,
                  color: Colors.white,
                ),
                label: const Text(
                  'Message Parent',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF004AAD),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileInfoCard(
    IconData icon,
    String label,
    String value,
    Color iconColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDF2F7)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4),
              ],
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7A99),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: label == 'Behavior'
                      ? iconColor
                      : const Color(0xFF1C2B4E),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStudentRow(
    String roll,
    String name,
    String attendance,
    String score,
    String status,
    Color statusColor,
    Color statusBg, {
    bool isLast = false,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              _selectedStudent = {
                'roll': roll,
                'name': name,
                'attendance': attendance,
                'score': score,
                'status': status,
              };
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Text(
                    roll,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7A99),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1C2B4E),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      attendance,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color:
                            double.parse(attendance.replaceAll('%', '')) >= 90
                            ? const Color(0xFF38A169)
                            : const Color(0xFFE67E22),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      score,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1C2B4E),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (!isLast) const Divider(height: 1, color: Color(0xFFF1F5F9)),
      ],
    );
  }
}
