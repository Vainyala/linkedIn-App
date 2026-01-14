
// widgets/experience_card.dart
import 'package:flutter/material.dart';
import '../models/experience.dart';

class ExperienceCard extends StatelessWidget {
  final Experience experience;

  const ExperienceCard({super.key, required this.experience});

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
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(Icons.work, color: Colors.blue, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  experience.position,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text('${experience.company} • ${experience.employmentType}'),
                const SizedBox(height: 2),
                Text(
                  '${experience.startDate} - ${experience.endDate ?? "Present"}',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                if (experience.location != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    experience.location!,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                ],
                if (experience.description != null) ...[
                  const SizedBox(height: 8),
                  Text(experience.description!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
