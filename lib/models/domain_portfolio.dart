
// models/domain_portfolio.dart
class DomainPortfolio {
  int id;
  String name;
  String description;
  String? color;

  DomainPortfolio({
    required this.id,
    required this.name,
    required this.description,
    this.color,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'color': color,
    };
  }

  factory DomainPortfolio.fromMap(Map<String, dynamic> map) {
    return DomainPortfolio(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      color: map['color'],
    );
  }
}