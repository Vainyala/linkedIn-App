class Education {
  int? id;
  String institution;
  String degree;
  String fieldOfStudy;
  String startDate;
  String? endDate;
  String? description;
  String? grade;
  bool showInDomain1;
  bool showInDomain2;
  bool showInDomain3;

  Education({
    this.id,
    required this.institution,
    required this.degree,
    required this.fieldOfStudy,
    required this.startDate,
    this.endDate,
    this.description,
    this.grade,
    this.showInDomain1 = true,
    this.showInDomain2 = true,
    this.showInDomain3 = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'institution': institution,
      'degree': degree,
      'fieldOfStudy': fieldOfStudy,
      'startDate': startDate,
      'endDate': endDate,
      'description': description,
      'grade': grade,
      'showInDomain1': showInDomain1 ? 1 : 0,
      'showInDomain2': showInDomain2 ? 1 : 0,
      'showInDomain3': showInDomain3 ? 1 : 0,
    };
  }

  factory Education.fromMap(Map<String, dynamic> map) {
    return Education(
      id: map['id'],
      institution: map['institution'],
      degree: map['degree'],
      fieldOfStudy: map['fieldOfStudy'],
      startDate: map['startDate'],
      endDate: map['endDate'],
      description: map['description'],
      grade: map['grade'],
      showInDomain1: map['showInDomain1'] == 1,
      showInDomain2: map['showInDomain2'] == 1,
      showInDomain3: map['showInDomain3'] == 1,
    );
  }
}