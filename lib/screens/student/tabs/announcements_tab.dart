import 'package:flutter/material.dart';

class AnnouncementsTab extends StatelessWidget {
  const AnnouncementsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          const Text(
            'Announcements',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1C2B4E),
            ),
          ),
          const SizedBox(height: 24),

          // Announcement Cards
          _buildAnnouncementCard(
            title: 'Parent-Teacher Meeting Scheduled',
            category: 'MEETING',
            categoryColor: const Color(0xFF3182CE),
            date: 'Feb 23, 2026',
            content:
                'Dear Parents, the Parent-Teacher Meeting for Class 10-A has been scheduled for March 5th, 2026 at 10:00 AM in the school auditorium. Please make it a point to attend.',
            hasAttachment: true,
          ),
          const SizedBox(height: 16),
          _buildAnnouncementCard(
            title: 'Mid-Term Examination Schedule Released',
            category: 'EXAM',
            categoryColor: const Color(0xFFDD6B20),
            date: 'Feb 21, 2026',
            content:
                'The detailed schedule for the upcoming Mid-Term Examination is now available. Students can check their respective exam timings and room numbers in the document.',
            hasAttachment: true,
          ),
          const SizedBox(height: 16),
          _buildAnnouncementCard(
            title: 'Annual Sports Day — Registration Open',
            category: 'EVENT',
            categoryColor: const Color(0xFF38A169),
            date: 'Feb 15, 2026',
            content:
                'The Annual Sports Day will be held on March 15th. Students interested in participating can register through their class teacher. Events include track & field, team sports, and cultural activities.',
            hasAttachment: true,
          ),
          const SizedBox(height: 16),
          _buildAnnouncementCard(
            title: 'Holiday Notice — Pongal Festival',
            category: 'HOLIDAY',
            categoryColor: const Color(0xFFE53E3E),
            date: 'Jan 10, 2026',
            content:
                'The school will remain closed from January 14th to January 17th on account of the Pongal festival. Classes will resume as normal on January 18th.',
            hasAttachment: true,
          ),
          const SizedBox(height: 16),
          _buildAnnouncementCard(
            title: 'New Library Books Collection',
            category: 'GENERAL',
            categoryColor: const Color(0xFF64748B),
            date: 'Jan 10, 2026',
            content:
                'We are pleased to inform that 200+ new books have been added to the school library across various subjects. Students are encouraged to explore the new collection.',
            hasAttachment: false,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildAnnouncementCard({
    required String title,
    required String category,
    required Color categoryColor,
    required String date,
    required String content,
    required bool hasAttachment,
  }) {
    return Container(
      width: double.infinity,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: categoryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    color: categoryColor,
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
              Icon(Icons.access_time, color: const Color(0xFFA0AEC0), size: 14),
              const SizedBox(width: 6),
              Text(
                date,
                style: const TextStyle(
                  color: Color(0xFFA0AEC0),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF6B7A99),
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (hasAttachment) ...[
            const SizedBox(height: 20),
            InkWell(
              onTap: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(
                    Icons.file_download_outlined,
                    color: Color(0xFF004AAD),
                    size: 18,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Download Attachment',
                    style: TextStyle(
                      color: Color(0xFF004AAD),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
