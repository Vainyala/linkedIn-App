
// widgets/certification_card.dart
import 'package:flutter/material.dart';
import '../models/certification.dart';

class CertificationCard extends StatelessWidget {
  final Certification certification;

  const CertificationCard({super.key, required this.certification});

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
              color: Colors.purple.shade100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(Icons.verified, color: Colors.purple, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  certification.title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(certification.issuer),
                const SizedBox(height: 2),
                Text(
                  certification.issueDate,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                if (certification.description != null) ...[
                  const SizedBox(height: 8),
                  Text(certification.description!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
