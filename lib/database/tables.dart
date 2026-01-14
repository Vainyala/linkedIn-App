// database/tables.dart
class DatabaseTables {
  // Table creation SQL statements
  static const String createUserProfileTable = '''
    CREATE TABLE user_profile (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      fullName TEXT NOT NULL,
      username TEXT NOT NULL,
      headline TEXT NOT NULL,
      bio TEXT NOT NULL,
      profileImageUrl TEXT,
      websiteUrl TEXT,
      location TEXT NOT NULL,
      connections INTEGER NOT NULL DEFAULT 0,
      posts INTEGER NOT NULL DEFAULT 0,
      views INTEGER NOT NULL DEFAULT 0,
      isOpenToWork INTEGER NOT NULL DEFAULT 0,
      isVerified INTEGER NOT NULL DEFAULT 0,
      topVoiceBadge TEXT
    )
  ''';

  static const String createEducationTable = '''
    CREATE TABLE education (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      institution TEXT NOT NULL,
      degree TEXT NOT NULL,
      fieldOfStudy TEXT NOT NULL,
      startDate TEXT NOT NULL,
      endDate TEXT,
      description TEXT,
      grade TEXT,
      showInDomain1 INTEGER NOT NULL DEFAULT 1,
      showInDomain2 INTEGER NOT NULL DEFAULT 1,
      showInDomain3 INTEGER NOT NULL DEFAULT 1
    )
  ''';

  static const String createExperienceTable = '''
    CREATE TABLE experience (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      company TEXT NOT NULL,
      position TEXT NOT NULL,
      employmentType TEXT NOT NULL,
      startDate TEXT NOT NULL,
      endDate TEXT,
      location TEXT,
      description TEXT,
      showInDomain1 INTEGER NOT NULL DEFAULT 1,
      showInDomain2 INTEGER NOT NULL DEFAULT 1,
      showInDomain3 INTEGER NOT NULL DEFAULT 1
    )
  ''';

  static const String createProjectsTable = '''
    CREATE TABLE projects (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      description TEXT NOT NULL,
      projectUrl TEXT,
      startDate TEXT,
      endDate TEXT,
      technologies TEXT,
      showInDomain1 INTEGER NOT NULL DEFAULT 1,
      showInDomain2 INTEGER NOT NULL DEFAULT 1,
      showInDomain3 INTEGER NOT NULL DEFAULT 1
    )
  ''';

  static const String createCertificationsTable = '''
    CREATE TABLE certifications (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      issuer TEXT NOT NULL,
      issueDate TEXT NOT NULL,
      expiryDate TEXT,
      credentialId TEXT,
      credentialUrl TEXT,
      description TEXT,
      showInDomain1 INTEGER NOT NULL DEFAULT 1,
      showInDomain2 INTEGER NOT NULL DEFAULT 1,
      showInDomain3 INTEGER NOT NULL DEFAULT 1
    )
  ''';

  static const String createSkillsTable = '''
    CREATE TABLE skills (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      endorsements INTEGER NOT NULL DEFAULT 0,
      showInDomain1 INTEGER NOT NULL DEFAULT 1,
      showInDomain2 INTEGER NOT NULL DEFAULT 1,
      showInDomain3 INTEGER NOT NULL DEFAULT 1
    )
  ''';

  static const String createDomainPortfoliosTable = '''
    CREATE TABLE domain_portfolios (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      description TEXT NOT NULL,
      color TEXT
    )
  ''';

  // Default domain portfolios data
  static const List<Map<String, dynamic>> defaultDomains = [
    {
      'id': 1,
      'name': 'App Development',
      'description': 'Flutter App Development portfolio',
      'color': '#2196F3'
    },
    {
      'id': 2,
      'name': 'Accountant',
      'description': 'Account Handle portfolio',
      'color': '#4CAF50'
    },
    {
      'id': 3,
      'name': 'UI/UX Design',
      'description': 'User interface and experience design portfolio',
      'color': '#FF9800'
    },
  ];
}