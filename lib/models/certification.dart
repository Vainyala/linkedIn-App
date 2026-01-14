class Certification {
  int? id;
  String title;
  String issuer;
  String issueDate;
  String? expiryDate;
  String? credentialId;
  String? credentialUrl;
  String? description;
  bool showInDomain1;
  bool showInDomain2;
  bool showInDomain3;

  Certification({
    this.id,
    required this.title,
    required this.issuer,
    required this.issueDate,
    this.expiryDate,
    this.credentialId,
    this.credentialUrl,
    this.description,
    this.showInDomain1 = true,
    this.showInDomain2 = true,
    this.showInDomain3 = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'issuer': issuer,
      'issueDate': issueDate,
      'expiryDate': expiryDate,
      'credentialId': credentialId,
      'credentialUrl': credentialUrl,
      'description': description,
      'showInDomain1': showInDomain1 ? 1 : 0,
      'showInDomain2': showInDomain2 ? 1 : 0,
      'showInDomain3': showInDomain3 ? 1 : 0,
    };
  }

  factory Certification.fromMap(Map<String, dynamic> map) {
    return Certification(
      id: map['id'],
      title: map['title'],
      issuer: map['issuer'],
      issueDate: map['issueDate'],
      expiryDate: map['expiryDate'],
      credentialId: map['credentialId'],
      credentialUrl: map['credentialUrl'],
      description: map['description'],
      showInDomain1: map['showInDomain1'] == 1,
      showInDomain2: map['showInDomain2'] == 1,
      showInDomain3: map['showInDomain3'] == 1,
    );
  }
}