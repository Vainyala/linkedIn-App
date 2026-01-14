class Skill {
  int? id;
  String name;
  int endorsements;
  bool showInDomain1;
  bool showInDomain2;
  bool showInDomain3;

  Skill({
    this.id,
    required this.name,
    this.endorsements = 0,
    this.showInDomain1 = true,
    this.showInDomain2 = true,
    this.showInDomain3 = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'endorsements': endorsements,
      'showInDomain1': showInDomain1 ? 1 : 0,
      'showInDomain2': showInDomain2 ? 1 : 0,
      'showInDomain3': showInDomain3 ? 1 : 0,
    };
  }

  factory Skill.fromMap(Map<String, dynamic> map) {
    return Skill(
      id: map['id'],
      name: map['name'],
      endorsements: map['endorsements'],
      showInDomain1: map['showInDomain1'] == 1,
      showInDomain2: map['showInDomain2'] == 1,
      showInDomain3: map['showInDomain3'] == 1,
    );
  }
}
