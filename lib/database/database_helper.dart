// database/database_helper.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_profile.dart';
import '../models/education.dart';
import '../models/experience.dart';
import '../models/project.dart';
import '../models/certification.dart';
import '../models/skill.dart';
import '../models/domain_portfolio.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('profile_manager.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';
    const textTypeNull = 'TEXT';
    const intTypeNull = 'INTEGER';

    // User Profile Table
    await db.execute('''
    CREATE TABLE user_profile (
      id $idType,
      fullName $textType,
      username $textType,
      headline $textType,
      bio $textType,
      profileImageUrl $textTypeNull,
      websiteUrl $textTypeNull,
      location $textType,
      connections $intType DEFAULT 0,
      posts $intType DEFAULT 0,
      views $intType DEFAULT 0,
      isOpenToWork $intType DEFAULT 0,
      isVerified $intType DEFAULT 0,
      topVoiceBadge $textTypeNull
    )
    ''');

    // Education Table
    await db.execute('''
    CREATE TABLE education (
      id $idType,
      institution $textType,
      degree $textType,
      fieldOfStudy $textType,
      startDate $textType,
      endDate $textTypeNull,
      description $textTypeNull,
      grade $textTypeNull,
      showInDomain1 $intType DEFAULT 1,
      showInDomain2 $intType DEFAULT 1,
      showInDomain3 $intType DEFAULT 1
    )
    ''');

    // Experience Table
    await db.execute('''
    CREATE TABLE experience (
      id $idType,
      company $textType,
      position $textType,
      employmentType $textType,
      startDate $textType,
      endDate $textTypeNull,
      location $textTypeNull,
      description $textTypeNull,
      showInDomain1 $intType DEFAULT 1,
      showInDomain2 $intType DEFAULT 1,
      showInDomain3 $intType DEFAULT 1
    )
    ''');

    // Projects Table
    await db.execute('''
    CREATE TABLE projects (
      id $idType,
      title $textType,
      description $textType,
      projectUrl $textTypeNull,
      startDate $textTypeNull,
      endDate $textTypeNull,
      technologies $textTypeNull,
      showInDomain1 $intType DEFAULT 1,
      showInDomain2 $intType DEFAULT 1,
      showInDomain3 $intType DEFAULT 1
    )
    ''');

    // Certifications Table
    await db.execute('''
    CREATE TABLE certifications (
      id $idType,
      title $textType,
      issuer $textType,
      issueDate $textType,
      expiryDate $textTypeNull,
      credentialId $textTypeNull,
      credentialUrl $textTypeNull,
      description $textTypeNull,
      showInDomain1 $intType DEFAULT 1,
      showInDomain2 $intType DEFAULT 1,
      showInDomain3 $intType DEFAULT 1
    )
    ''');

    // Skills Table
    await db.execute('''
    CREATE TABLE skills (
      id $idType,
      name $textType,
      endorsements $intType DEFAULT 0,
      showInDomain1 $intType DEFAULT 1,
      showInDomain2 $intType DEFAULT 1,
      showInDomain3 $intType DEFAULT 1
    )
    ''');

    // Domain Portfolios Table
    await db.execute('''
    CREATE TABLE domain_portfolios (
      id $idType,
      name $textType,
      description $textType,
      color $textTypeNull
    )
    ''');

    // Insert default domains
    await db.insert('domain_portfolios', {
      'id': 1,
      'name': 'App Development',
      'description': 'Flutter App Development portfolio',
      'color': '#2196F3'
    });
    await db.insert('domain_portfolios', {
      'id': 2,
      'name': 'Accountant',
      'description': 'Account Handle portfolio',
      'color': '#4CAF50'
    });
    await db.insert('domain_portfolios', {
      'id': 3,
      'name': 'UI/UX Design',
      'description': 'User interface and experience design portfolio',
      'color': '#FF9800'
    });
  }

  // ==================== USER PROFILE OPERATIONS ====================
  Future<int> createUserProfile(UserProfile profile) async {
    final db = await database;
    return await db.insert('user_profile', profile.toMap());
  }

  Future<UserProfile?> getUserProfile() async {
    final db = await database;
    final maps = await db.query('user_profile', limit: 1);
    if (maps.isNotEmpty) {
      return UserProfile.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateUserProfile(UserProfile profile) async {
    final db = await database;
    return await db.update(
      'user_profile',
      profile.toMap(),
      where: 'id = ?',
      whereArgs: [profile.id],
    );
  }

  // ==================== EDUCATION OPERATIONS ====================
  Future<int> createEducation(Education education) async {
    final db = await database;
    return await db.insert('education', education.toMap());
  }

  Future<List<Education>> getEducations({int? domainId}) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('education');

    List<Education> educations = maps.map((e) => Education.fromMap(e)).toList();

    if (domainId != null) {
      educations = educations.where((edu) {
        if (domainId == 1) return edu.showInDomain1;
        if (domainId == 2) return edu.showInDomain2;
        if (domainId == 3) return edu.showInDomain3;
        return true;
      }).toList();
    }

    return educations;
  }

  Future<int> updateEducation(Education education) async {
    final db = await database;
    return await db.update(
      'education',
      education.toMap(),
      where: 'id = ?',
      whereArgs: [education.id],
    );
  }

  Future<int> deleteEducation(int id) async {
    final db = await database;
    return await db.delete(
      'education',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ==================== EXPERIENCE OPERATIONS ====================
  Future<int> createExperience(Experience experience) async {
    final db = await database;
    return await db.insert('experience', experience.toMap());
  }

  Future<List<Experience>> getExperiences({int? domainId}) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('experience');

    List<Experience> experiences = maps.map((e) => Experience.fromMap(e)).toList();

    if (domainId != null) {
      experiences = experiences.where((exp) {
        if (domainId == 1) return exp.showInDomain1;
        if (domainId == 2) return exp.showInDomain2;
        if (domainId == 3) return exp.showInDomain3;
        return true;
      }).toList();
    }

    return experiences;
  }

  Future<int> updateExperience(Experience experience) async {
    final db = await database;
    return await db.update(
      'experience',
      experience.toMap(),
      where: 'id = ?',
      whereArgs: [experience.id],
    );
  }

  Future<int> deleteExperience(int id) async {
    final db = await database;
    return await db.delete(
      'experience',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ==================== PROJECT OPERATIONS ====================
  Future<int> createProject(Project project) async {
    final db = await database;
    return await db.insert('projects', project.toMap());
  }

  Future<List<Project>> getProjects({int? domainId}) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('projects');

    List<Project> projects = maps.map((e) => Project.fromMap(e)).toList();

    if (domainId != null) {
      projects = projects.where((proj) {
        if (domainId == 1) return proj.showInDomain1;
        if (domainId == 2) return proj.showInDomain2;
        if (domainId == 3) return proj.showInDomain3;
        return true;
      }).toList();
    }

    return projects;
  }

  Future<int> updateProject(Project project) async {
    final db = await database;
    return await db.update(
      'projects',
      project.toMap(),
      where: 'id = ?',
      whereArgs: [project.id],
    );
  }

  Future<int> deleteProject(int id) async {
    final db = await database;
    return await db.delete(
      'projects',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ==================== CERTIFICATION OPERATIONS ====================
  Future<int> createCertification(Certification cert) async {
    final db = await database;
    return await db.insert('certifications', cert.toMap());
  }

  Future<List<Certification>> getCertifications({int? domainId}) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('certifications');

    List<Certification> certs = maps.map((e) => Certification.fromMap(e)).toList();

    if (domainId != null) {
      certs = certs.where((cert) {
        if (domainId == 1) return cert.showInDomain1;
        if (domainId == 2) return cert.showInDomain2;
        if (domainId == 3) return cert.showInDomain3;
        return true;
      }).toList();
    }

    return certs;
  }

  Future<int> updateCertification(Certification cert) async {
    final db = await database;
    return await db.update(
      'certifications',
      cert.toMap(),
      where: 'id = ?',
      whereArgs: [cert.id],
    );
  }

  Future<int> deleteCertification(int id) async {
    final db = await database;
    return await db.delete(
      'certifications',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ==================== SKILL OPERATIONS ====================
  Future<int> createSkill(Skill skill) async {
    final db = await database;
    return await db.insert('skills', skill.toMap());
  }

  Future<List<Skill>> getSkills({int? domainId}) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('skills');

    List<Skill> skills = maps.map((e) => Skill.fromMap(e)).toList();

    if (domainId != null) {
      skills = skills.where((skill) {
        if (domainId == 1) return skill.showInDomain1;
        if (domainId == 2) return skill.showInDomain2;
        if (domainId == 3) return skill.showInDomain3;
        return true;
      }).toList();
    }

    return skills;
  }

  Future<int> updateSkill(Skill skill) async {
    final db = await database;
    return await db.update(
      'skills',
      skill.toMap(),
      where: 'id = ?',
      whereArgs: [skill.id],
    );
  }

  Future<int> deleteSkill(int id) async {
    final db = await database;
    return await db.delete(
      'skills',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ==================== DOMAIN PORTFOLIO OPERATIONS ====================
  Future<List<DomainPortfolio>> getDomainPortfolios() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('domain_portfolios');
    return maps.map((e) => DomainPortfolio.fromMap(e)).toList();
  }

  Future<DomainPortfolio?> getDomainPortfolio(int id) async {
    final db = await database;
    final maps = await db.query(
      'domain_portfolios',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return DomainPortfolio.fromMap(maps.first);
    }
    return null;
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}