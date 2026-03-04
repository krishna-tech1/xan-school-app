import 'package:flutter/material.dart';

class LibraryTab extends StatelessWidget {
  const LibraryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Row
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  Icons.menu_book_rounded,
                  '2',
                  'Books Issued',
                  const Color(0xFF004AAD),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  Icons.error_outline_rounded,
                  '1',
                  'Overdue',
                  const Color(0xFFE53E3E),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  Icons.calendar_today_rounded,
                  'Mar 5',
                  'Next Due Date',
                  const Color(0xFF004AAD),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search Books...',
                hintStyle: TextStyle(color: Color(0xFFA0AEC0), fontSize: 14),
                border: InputBorder.none,
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: Color(0xFFA0AEC0),
                  size: 18,
                ),
                prefixIconConstraints: BoxConstraints(minWidth: 32),
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Books Section
          const Text(
            'Books',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 12),
          _buildBookCard(
            'NCERT Mathematics Class 10',
            'NCERT • 978-81-7450-123',
            '6 copies',
            'AVAILABLE',
            Colors.green,
            const Color(0xFFC6F6D5),
          ),
          _buildBookCard(
            'Calculus: Early Transcendentals',
            'NCERT • 978-81-7450-123',
            '6 copies',
            'ISSUED',
            Colors.orange,
            const Color(0xFFFEF3E7),
          ),
          _buildBookCard(
            'Calculus: Early Transcendentals',
            'NCERT • 978-81-7450-123',
            '6 copies',
            'OVERDUE',
            Colors.redAccent,
            const Color(0xFFFFF5F5),
          ),

          const SizedBox(height: 28),

          // Issue History Section
          const Text(
            'Issue History',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 12),
          _buildHistoryCard(
            'Calculus: Early Transcendentals',
            'Issued: Feb 10, 2026 • Due: Mar 10, 2026',
            'Active',
            const Color(0xFF3182CE),
            const Color(0xFFEBF8FF),
          ),
          _buildHistoryCard(
            'Trigonometry',
            'Issued: Feb 10, 2026 • Due: Mar 10, 2026',
            'Overdue',
            const Color(0xFFE53E3E),
            const Color(0xFFFFF5F5),
          ),
          _buildHistoryCard(
            'Calculus: Early Transcendentals',
            'Issued: Feb 10, 2026 • Due: Mar 10, 2026',
            'Returned',
            const Color(0xFF38A169),
            const Color(0xFFC6F6D5),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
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
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF6B7A99),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookCard(
    String title,
    String detail,
    String copies,
    String status,
    Color statusColor,
    Color statusBg,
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
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            detail,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7A99)),
          ),
          const SizedBox(height: 12),
          Text(
            copies,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(
    String title,
    String detail,
    String status,
    Color statusColor,
    Color statusBg,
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
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: statusColor.withOpacity(0.1)),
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
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.access_time_rounded,
                size: 14,
                color: const Color(0xFF6B7A99).withOpacity(0.7),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  detail,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6B7A99),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
