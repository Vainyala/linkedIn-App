class Experience {
  int? id;
  String company;
  String position;
  String employmentType;
  String startDate;
  String? endDate;
  String? location;
  String? description;
  bool showInDomain1;
  bool showInDomain2;
  bool showInDomain3;

  Experience({
    this.id,
    required this.company,
    required this.position,
    required this.employmentType,
    required this.startDate,
    this.endDate,
    this.location,
    this.description,
    this.showInDomain1 = true,
    this.showInDomain2 = true,
    this.showInDomain3 = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'company': company,
      'position': position,
      'employmentType': employmentType,
      'startDate': startDate,
      'endDate': endDate,
      'location': location,
      'description': description,
      'showInDomain1': showInDomain1 ? 1 : 0,
      'showInDomain2': showInDomain2 ? 1 : 0,
      'showInDomain3': showInDomain3 ? 1 : 0,
    };
  }

  factory Experience.fromMap(Map<String, dynamic> map) {
    return Experience(
      id: map['id'],
      company: map['company'],
      position: map['position'],
      employmentType: map['employmentType'],
      startDate: map['startDate'],
      endDate: map['endDate'],
      location: map['location'],
      description: map['description'],
      showInDomain1: map['showInDomain1'] == 1,
      showInDomain2: map['showInDomain2'] == 1,
      showInDomain3: map['showInDomain3'] == 1,
    );
  }
}