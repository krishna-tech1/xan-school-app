import 'package:flutter/material.dart';

class ParentDocumentsTab extends StatelessWidget {
  const ParentDocumentsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with Upload Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Documents',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C2B4E),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.upload_rounded,
                  size: 16,
                  color: Colors.white,
                ),
                label: const Text(
                  'Upload',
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

          // Document Items
          _buildDocumentCard(
            category: 'REPORT CARD',
            categoryColor: const Color(0xFF3182CE),
            title: 'Report Card — Term 1 (2025-26)',
            fileType: 'PDF',
            fileSize: '1.2 MB',
            date: 'Dec 20, 2025',
          ),
          const SizedBox(height: 16),
          _buildDocumentCard(
            category: 'STUDENT DOCUMENT',
            categoryColor: const Color(0xFF805AD5),
            title: 'Transfer Certificate',
            fileType: 'PDF',
            fileSize: '0.5 MB',
            date: 'Aug 15, 2024',
          ),
          const SizedBox(height: 16),
          _buildDocumentCard(
            category: 'CERTIFICATE',
            categoryColor: const Color(0xFF38A169),
            title: 'Report Card — Term 1 (2025-26)',
            fileType: 'PDF',
            fileSize: '1.2 MB',
            date: 'Dec 20, 2025',
          ),
          const SizedBox(height: 16),
          _buildDocumentCard(
            category: 'FEE RECEIPT',
            categoryColor: const Color(0xFFDD6B20),
            title: 'Fee Receipt — Q3 2025',
            fileType: 'PDF',
            fileSize: '0.8 MB',
            date: 'Aug 15, 2024',
          ),
          const SizedBox(height: 16),
          _buildDocumentCard(
            category: 'STUDENT DOCUMENT',
            categoryColor: const Color(0xFF805AD5),
            title: 'Report Card Student ID Card (2025-26)',
            fileType: 'JPG',
            fileSize: '0.5 MB',
            date: 'Aug 20, 2024',
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildDocumentCard({
    required String category,
    required Color categoryColor,
    required String title,
    required String fileType,
    required String fileSize,
    required String date,
  }) {
    return Container(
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
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: categoryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    category,
                    style: TextStyle(
                      color: categoryColor,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1C2B4E),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$fileType  •  $fileSize  •  $date',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFA0AEC0),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.file_download_outlined,
              color: Color(0xFFA0AEC0),
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}
