
// widgets/domain_selector_widget.dart
import 'package:flutter/material.dart';
import '../models/domain_portfolio.dart';
import '../models/skill.dart';

class DomainSelectorWidget extends StatelessWidget {
  final List<DomainPortfolio> domains;
  final int selectedDomainId;
  final Function(int) onDomainSelected;

  const DomainSelectorWidget({
    super.key,
    required this.domains,
    required this.selectedDomainId,
    required this.onDomainSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: domains.map((domain) {
        final isSelected = selectedDomainId == domain.id;
        return ChoiceChip(
          label: Text(domain.name),
          selected: isSelected,
          onSelected: (selected) => onDomainSelected(domain.id),
          selectedColor: _getColorFromHex(domain.color).withOpacity(0.3),
          backgroundColor: Colors.grey.shade200,
        );
      }).toList(),
    );
  }

  Color _getColorFromHex(String? hexColor) {
    if (hexColor == null) return Colors.blue;
    return Color(int.parse(hexColor.substring(1, 7), radix: 16) + 0xFF000000);
  }
}