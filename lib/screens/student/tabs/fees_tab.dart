import 'package:flutter/material.dart';

class FeesTab extends StatelessWidget {
  const FeesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Fee',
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
          const SizedBox(height: 24),

          // Top Highlights Cards
          _buildHighLevelCard('Annual Fee', '₹35,500', null),
          const SizedBox(height: 12),
          _buildHighLevelCard(
            'Total Paid',
            '₹1,10,500',
            const Color(0xFF38A169),
          ),
          const SizedBox(height: 12),
          _buildHighLevelCard('Pending', '₹25,000', const Color(0xFFE53E3E)),

          const SizedBox(height: 32),

          // Fee Breakdown Card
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
                  'Fee Breakdown',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                const SizedBox(height: 20),
                _buildBreakdownItem(
                  'Tuition Fee',
                  'Quarterly ( 1/4 year )',
                  '₹25,000',
                ),
                _buildBreakdownItem('Lab Fee', 'Annual ( 1 year )', '₹3,000'),
                _buildBreakdownItem(
                  'Library Fee',
                  'Annual ( 1 year )',
                  '₹1,500',
                ),
                _buildBreakdownItem(
                  'Sports Fee',
                  'Annual ( 1 year )',
                  '₹2,000',
                ),
                _buildBreakdownItem(
                  'Computer Lab Fee',
                  'Annual ( 1 year )',
                  '₹2,500',
                ),
                _buildBreakdownItem(
                  'Activity Fee',
                  'Annual ( 1 year )',
                  '₹1,500',
                ),
                const Divider(height: 32, color: Color(0xFFF1F5F9)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Total',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1C2B4E),
                      ),
                    ),
                    Text(
                      '₹35,500',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1C2B4E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Installment Status Card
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
                  'Installment Status',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                const SizedBox(height: 20),
                _buildInstallmentItem(
                  'Q1 (Apr–Jun 2025)',
                  'Due: Apr 15, 2025 • Paid: Apr 10, 2025',
                  '₹25,500',
                  'PAID',
                  const Color(0xFF38A169),
                ),
                _buildInstallmentItem(
                  'Q2 (Jul–Sep 2025)',
                  'Due: Jul 15, 2025 • Paid: Jul 12, 2025',
                  '₹25,000',
                  'PAID',
                  const Color(0xFF38A169),
                ),
                _buildInstallmentItem(
                  'Q3 (Oct–Dec 2025)',
                  'Due: Oct 15, 2025 • Paid: Oct 14, 2025',
                  '₹25,000',
                  'PAID',
                  const Color(0xFF38A169),
                ),
                _buildInstallmentItem(
                  'Q4 (Jan–Mar 2026)',
                  'Due: Jan 15, 2026',
                  '₹25,000',
                  'OVERDUE',
                  const Color(0xFFE53E3E),
                ),
                _buildInstallmentItem(
                  'Annual Fees',
                  'Due: Apr 10, 2025 • Paid: Apr 10, 2025',
                  '₹10,000',
                  'PAID',
                  const Color(0xFF38A169),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Payment History Table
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
                  'Payment History',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'DATE',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFA0AEC0),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'AMOUNT',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFA0AEC0),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'ACTION',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFA0AEC0),
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 32, color: Color(0xFFF1F5F9)),
                _buildHistoryRow('Oct 14, 2025', '₹25,000'),
                _buildHistoryRow('Jul 12, 2025', '₹25,000'),
                _buildHistoryRow('Apr 10, 2025', '₹10,000'),
                _buildHistoryRow('Apr 10, 2025', '₹25,000'),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildHighLevelCard(String label, String value, Color? color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20),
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (color != null) ...[
                Icon(
                  color == const Color(0xFF38A169)
                      ? Icons.check_circle_rounded
                      : Icons.cancel_rounded,
                  color: color,
                  size: 14,
                ),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6B7A99),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color ?? const Color(0xFF1C2B4E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownItem(String title, String subtitle, String amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2B4E),
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 11, color: Color(0xFFA0AEC0)),
              ),
            ],
          ),
          Text(
            amount,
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

  Widget _buildInstallmentItem(
    String title,
    String details,
    String amount,
    String status,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(
              status == 'PAID'
                  ? Icons.check_circle_rounded
                  : Icons.info_outline_rounded,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  details,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFFA0AEC0),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2B4E),
                ),
              ),
              Text(
                status,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryRow(String date, String amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              date,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1C2B4E),
              ),
            ),
          ),
          Expanded(
            child: Text(
              amount,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1C2B4E),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () {},
              child: Row(
                children: const [
                  Icon(
                    Icons.file_download_outlined,
                    color: Color(0xFF004AAD),
                    size: 16,
                  ),
                  SizedBox(width: 4),
                  Text(
                    'Receipt',
                    style: TextStyle(
                      color: Color(0xFF004AAD),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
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
}
