class Project {
  int? id;
  String title;
  String description;
  String? projectUrl;
  String? startDate;
  String? endDate;
  String? technologies;
  bool showInDomain1;
  bool showInDomain2;
  bool showInDomain3;

  Project({
    this.id,
    required this.title,
    required this.description,
    this.projectUrl,
    this.startDate,
    this.endDate,
    this.technologies,
    this.showInDomain1 = true,
    this.showInDomain2 = true,
    this.showInDomain3 = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'projectUrl': projectUrl,
      'startDate': startDate,
      'endDate': endDate,
      'technologies': technologies,
      'showInDomain1': showInDomain1 ? 1 : 0,
      'showInDomain2': showInDomain2 ? 1 : 0,
      'showInDomain3': showInDomain3 ? 1 : 0,
    };
  }

  factory Project.fromMap(Map<String, dynamic> map) {
    return Project(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      projectUrl: map['projectUrl'],
      startDate: map['startDate'],
      endDate: map['endDate'],
      technologies: map['technologies'],
      showInDomain1: map['showInDomain1'] == 1,
      showInDomain2: map['showInDomain2'] == 1,
      showInDomain3: map['showInDomain3'] == 1,
    );
  }
}