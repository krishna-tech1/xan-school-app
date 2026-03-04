import 'package:flutter/material.dart';

class DocumentsTab extends StatefulWidget {
  const DocumentsTab({super.key});

  @override
  State<DocumentsTab> createState() => _DocumentsTabState();
}

class _DocumentsTabState extends State<DocumentsTab> {
  String _selectedCategory = 'All';
  final List<String> _categories = [
    'All',
    'Admin',
    'Exam',
    'School',
    'Resources',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Upload Button
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(
              Icons.file_upload_outlined,
              color: Colors.white,
              size: 20,
            ),
            label: const Text(
              'Upload Document',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF004AAD),
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
          ),
        ),

        // Categories Chips
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              return _buildCategoryChip(_categories[index]);
            },
          ),
        ),

        const SizedBox(height: 16),

        // Documents List
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildDocumentCard(
                'Report Card — Term 1 (2025-26)',
                'STUDY MATERIAL',
                'PDF • 1.2 MB • Dec 20, 2025',
                const Color(0xFFEBF8FF),
                const Color(0xFF3182CE),
              ),
              _buildDocumentCard(
                'Statistics Formula Sheet',
                'STUDY MATERIAL',
                'PDF • 0.5 MB • Aug 15, 2024',
                const Color(0xFFEBF8FF),
                const Color(0xFF3182CE),
              ),
              _buildDocumentCard(
                '10-A Mid-Term Question Paper',
                'EXAM',
                'DOCX • 1.2 MB • Dec 20, 2025',
                const Color(0xFFEBF4FF),
                const Color(0xFF004AAD),
              ),
              _buildDocumentCard(
                'Class 10-A Student List',
                'ADMIN',
                'XLSX • 0.5 MB • Aug 15, 2024',
                const Color(0xFFF7FAFC),
                const Color(0xFF4A5568),
              ),
              _buildDocumentCard(
                'Annual Academic Calendar 2025-26',
                'SCHOOL DOCUMENT',
                'JPG • 0.5 MB • Aug 20, 2024',
                const Color(0xFFE6FFFA),
                const Color(0xFF319795),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryChip(String label) {
    bool isSelected = _selectedCategory == label;
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          if (selected) {
            setState(() {
              _selectedCategory = label;
            });
          }
        },
        selectedColor: const Color(0xFF004AAD),
        checkmarkColor: const Color(0xFF4ADE80), // Light green tick
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF6B7A99),
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
        ),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isSelected
                ? const Color(0xFF004AAD)
                : const Color(0xFFE2E8F0),
          ),
        ),
      ),
    );
  }

  Widget _buildDocumentCard(
    String title,
    String type,
    String details,
    Color typeBg,
    Color typeColor,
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
            crossAxisAlignment: CrossAxisAlignment.start,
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
                        color: typeBg,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        type,
                        style: TextStyle(
                          color: typeColor,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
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
                  ],
                ),
              ),
              const Icon(
                Icons.file_download_outlined,
                color: Color(0xFF004AAD),
                size: 22,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            details,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFFA0AEC0),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
