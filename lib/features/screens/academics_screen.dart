import 'package:flutter/material.dart';
import '../../database/data.dart';

class AcademicsTab extends StatefulWidget {
  final UserAccount user;
  const AcademicsTab({super.key, required this.user});

  @override
  State<AcademicsTab> createState() => _AcademicsTabState();
}

class _AcademicsTabState extends State<AcademicsTab> {
  static const Color primaryGreen = Color(0xFF1B5E20);
  String _selectedSemester = 'First Semester';

  @override
  Widget build(BuildContext context) {
    final filteredGrades = widget.user.grades
        .where((g) => g.semester == _selectedSemester)
        .toList();

    double averageGrade = 0.0;
    if (filteredGrades.isNotEmpty) {
      double total = filteredGrades.fold(0, (sum, item) => sum + item.score);
      averageGrade = total / filteredGrades.length;
    }

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Academic Evaluation',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey,
            ),
          ),
          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [_buildSemesterDropdown(), _buildGpaCard(averageGrade)],
          ),
          const SizedBox(height: 24),

          Expanded(
            child: filteredGrades.isEmpty
                ? const Center(
                    child: Text('No academic evaluations published yet.'),
                  )
                : ListView.builder(
                    itemCount: filteredGrades.length,
                    itemBuilder: (context, index) {
                      final record = filteredGrades[index];
                      final bool isPassing = record.score >= 75.0;
                      return Card(
                        color: Colors.white,
                        elevation: 0.5,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: Icon(
                            isPassing
                                ? Icons.bookmark_added_rounded
                                : Icons.bookmark_remove_rounded,
                            color: isPassing ? primaryGreen : Colors.red[800],
                          ),
                          title: Text(
                            record.subject,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isPassing
                                  ? primaryGreen.withValues(alpha: 0.15)
                                  : Colors.red[50],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              record.score.toStringAsFixed(1),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isPassing
                                    ? primaryGreen
                                    : Colors.red[800],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSemesterDropdown() => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey[300]!),
    ),
    child: PopupMenuButton<String>(
      initialValue: _selectedSemester,
      onSelected: (String newValue) =>
          setState(() => _selectedSemester = newValue),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            const Icon(Icons.event_note_rounded, color: primaryGreen, size: 18),
            const SizedBox(width: 8),
            Text(
              _selectedSemester,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: primaryGreen,
              size: 18,
            ),
          ],
        ),
      ),
      itemBuilder: (BuildContext context) => const [
        PopupMenuItem<String>(
          value: 'First Semester',
          child: Text('First Semester'),
        ),
        PopupMenuItem<String>(
          value: 'Second Semester',
          child: Text('Second Semester'),
        ),
      ],
    ),
  );

  Widget _buildGpaCard(double average) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey[300]!),
    ),
    child: Row(
      children: [
        const Text(
          "SEM GPA",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          average.toStringAsFixed(2),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: primaryGreen,
          ),
        ),
      ],
    ),
  );
}
