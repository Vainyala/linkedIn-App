
// widgets/education_card.dart
import 'package:flutter/material.dart';
import '../models/education.dart';

class EducationCard extends StatelessWidget {
  final Education education;

  const EducationCard({super.key, required this.education});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.teal.shade100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(Icons.school, color: Colors.teal, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  education.institution,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text('${education.degree} - ${education.fieldOfStudy}'),
                const SizedBox(height: 2),
                Text(
                  '${education.startDate} - ${education.endDate ?? "Present"}',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                if (education.description != null) ...[
                  const SizedBox(height: 8),
                  Text(education.description!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
