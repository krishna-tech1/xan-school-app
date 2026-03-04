import 'package:flutter/material.dart';

class TransportTab extends StatelessWidget {
  const TransportTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Transport',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2B4E),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.sync_rounded,
                  size: 16,
                  color: Colors.white,
                ),
                label: const Text(
                  'Change Stop',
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

          // Overview Statistics Grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.05,
            children: [
              _buildStatCard(
                Icons.directions_bus_rounded,
                'Bus #5',
                'DL-01-AB-1234',
                Colors.blue,
              ),
              _buildStatCard(
                Icons.location_on_rounded,
                'MG Road',
                'Pickup Stop',
                Colors.purple,
              ),
              _buildStatCard(
                Icons.access_time_filled_rounded,
                '7:30 AM',
                'Pickup Time',
                Colors.green,
              ),
              _buildStatCard(
                Icons.payments_rounded,
                '₹3,000/mo',
                'Transport Fee',
                Colors.orange,
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Route Stops Timeline
          const Text(
            'Route Stops',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 20),
          _buildTransportRoute(),

          const SizedBox(height: 32),

          // Driver & Conductor Details
          const Text(
            'Personnel Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 16),
          _buildContactCard('Mr. Ramesh Kumar', 'Driver'),
          const SizedBox(height: 12),
          _buildContactCard('Mr. Suresh', 'Conductor'),

          const SizedBox(height: 32),

          // Transport Fee Summary
          const Text(
            'Fee Summary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 16),
          _buildFeeSummaryCard(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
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
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFFA0AEC0),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransportRoute() {
    final stops = [
      {
        'stop': 'Green Park (Start)',
        'distance': '9 km from school',
        'time': '7:10 AM',
        'isActive': false,
        'isLast': false,
      },
      {
        'stop': 'Lajpat Nagar',
        'distance': '7 km from school',
        'time': '7:20 AM',
        'isActive': false,
        'isLast': false,
      },
      {
        'stop': "MG Road (Aaryan's Stop)",
        'distance': '3 km from school',
        'time': '7:35 AM',
        'isActive': true,
        'isLast': false,
      },
      {
        'stop': 'Dwarka Sector 5',
        'distance': '2 km from school',
        'time': '7:50 AM',
        'isActive': false,
        'isLast': false,
      },
      {
        'stop': 'School (End)',
        'distance': '0 km from school',
        'time': '8:10 AM',
        'isActive': false,
        'isLast': true,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: stops
            .map(
              (s) => _buildRouteStop(
                s['stop'] as String,
                s['distance'] as String,
                s['time'] as String,
                s['isActive'] as bool,
                isLast: s['isLast'] as bool,
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildRouteStop(
    String stop,
    String distance,
    String time,
    bool isActive, {
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left timeline column — fixed width, no Expanded
        SizedBox(
          width: 24,
          child: Column(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFF004AAD) : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isActive
                        ? const Color(0xFF004AAD)
                        : const Color(0xFFE2E8F0),
                    width: isActive ? 6 : 2,
                  ),
                ),
              ),
              if (!isLast)
                Container(width: 2, height: 48, color: const Color(0xFFE2E8F0)),
            ],
          ),
        ),
        const SizedBox(width: 16),
        // Right content — takes remaining width
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stop,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: isActive
                              ? const Color(0xFF004AAD)
                              : const Color(0xFF1C2B4E),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        distance,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFFA0AEC0),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? const Color(0xFF004AAD)
                        : const Color(0xFFEBF4FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    time,
                    style: TextStyle(
                      color: isActive ? Colors.white : const Color(0xFF004AAD),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactCard(String name, String role) {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2B4E),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                role,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6B7A99),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Color(0xFF004AAD),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.phone_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeeSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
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
          _buildSummaryRow('Monthly Fee', '₹3,000', isBold: true),
          const SizedBox(height: 16),
          _buildSummaryRow(
            'Status (Feb 2026)',
            'Paid',
            valueColor: Colors.green,
          ),
          const SizedBox(height: 24),
          const Divider(color: Color(0xFFF1F5F9)),
          const SizedBox(height: 16),
          _buildSummaryRow('Next Due Date', 'Mar 5, 2026', isBoldValue: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value, {
    bool isBold = false,
    bool isBoldValue = false,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: const Color(0xFF6B7A99),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBoldValue || isBold
                ? FontWeight.bold
                : FontWeight.w600,
            color: valueColor ?? const Color(0xFF1C2B4E),
          ),
        ),
      ],
    );
  }
}
