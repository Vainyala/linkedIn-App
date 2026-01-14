// main.dart
import 'package:flutter/material.dart';
import 'screens/dashboard_page.dart';
import 'database/database_helper.dart';
import 'models/user_profile.dart';
import 'models/education.dart';
import 'models/experience.dart';
import 'models/project.dart';
import 'models/certification.dart';
import 'models/skill.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize database with dummy data
  await _initializeDummyData();

  runApp(const MyApp());
}

Future<void> _initializeDummyData() async {
  final db = DatabaseHelper.instance;

  // Check if user profile exists
  final existingProfile = await db.getUserProfile();
  if (existingProfile == null) {
    // Create user profile
    await db.createUserProfile(UserProfile(
      fullName: 'Samal Vainyala',
      username: 'vainyala_samal',
      headline: 'Mobile App Developer',
      bio: 'Flutter Developer | Passionate About Building Mobile Applications | Specializing in creating intuitive and performant mobile experiences with a single codebase (Flutter/Dart)',
      websiteUrl: 'vainyala.samal',
      location: 'Maharashtra',
      connections: 400,
      posts: 15,
      views: 842,
      isOpenToWork: true,
      isVerified: true,
      topVoiceBadge: 'TOP VOICE',
    ));

    // Add Education
    await db.createEducation(Education(
      institution: 'Rhode Island School of Design',
      degree: 'Bachelor of Fine Arts',
      fieldOfStudy: 'Graphic Design',
      startDate: '2016',
      endDate: '2020',
      description: 'Specialized in interaction design and typography.',
      grade: '3.8 GPA',
      showInDomain1: false, // Not for App Dev
      showInDomain2: false, // Not for 'Accountant'
      showInDomain3: true,  // Show in UI/UX
    ));

    await db.createEducation(Education(
      institution: 'Stanford University',
      degree: 'Professional Certificate',
      fieldOfStudy: 'HCI & Design Thinking',
      startDate: '2021',
      endDate: '2021',
      description: 'Intensive program focused on advanced user research.',
      showInDomain1: true,
      showInDomain2: false,
      showInDomain3: true,
    ));

    // Add Experience
    await db.createExperience(Experience(
      company: 'Linear',
      position: 'Senior Product Designer',
      employmentType: 'Full-time',
      startDate: 'Jan 2022',
      location: 'San Francisco, CA',
      description: 'Leading design systems and core product experiences for the high-performance engineering tool.',
      showInDomain1: true,
      showInDomain2: false,
      showInDomain3: true,
    ));

    await db.createExperience(Experience(
      company: 'Airbnb',
      position: 'UX Designer',
      employmentType: 'Full-time',
      startDate: 'May 2020',
      endDate: 'Dec 2021',
      location: 'San Francisco, CA',
      description: 'Focused on host experience and mobile booking conversion flows.',
      showInDomain1: false,
      showInDomain2: false,
      showInDomain3: true,
    ));

    // Add Projects
    await db.createProject(Project(
      title: 'E-commerce Platform Redesign',
      description: 'Complete redesign of checkout flow resulting in 35% conversion increase.',
      projectUrl: 'https://alexrivera.design/ecommerce',
      startDate: 'Mar 2023',
      endDate: 'Jun 2023',
      technologies: 'Figma, React, TypeScript',
      showInDomain1: true,
      showInDomain2: false,
      showInDomain3: true,
    ));

    await db.createProject(Project(
      title: 'ML Dashboard for Analytics',
      description: 'Built interactive dashboard for visualizing machine learning model predictions.',
      projectUrl: 'https://github.com/alexrivera/ml-dashboard',
      startDate: 'Jan 2023',
      endDate: 'Apr 2023',
      technologies: 'Python, Plotly, Dash',
      showInDomain1: false,
      showInDomain2: true,
      showInDomain3: false,
    ));

    await db.createProject(Project(
      title: 'Design System Library',
      description: 'Created comprehensive design system with 50+ components.',
      technologies: 'Figma, Storybook, React',
      showInDomain1: true,
      showInDomain2: false,
      showInDomain3: true,
    ));

    // Add Certifications
    await db.createCertification(Certification(
      title: 'Advanced Design Systems Professional',
      issuer: 'Interaction Design Foundation',
      issueDate: 'Mar 2023',
      credentialId: 'IDF-ADS-2023-AR847',
      description: 'Comprehensive certification covering design tokens and component architecture.',
      showInDomain1: false,
      showInDomain2: false,
      showInDomain3: true,
    ));

    await db.createCertification(Certification(
      title: 'Google UX Design Certificate',
      issuer: 'Coursera / Google',
      issueDate: 'Jan 2021',
      credentialId: 'GOOG-UX-2021-AR329',
      description: 'Professional certificate program covering UX design fundamentals.',
      showInDomain1: false,
      showInDomain2: false,
      showInDomain3: true,
    ));

    await db.createCertification(Certification(
      title: 'AWS Certified Solutions Architect',
      issuer: 'Amazon Web Services',
      issueDate: 'Sep 2022',
      expiryDate: 'Sep 2025',
      credentialId: 'AWS-CSA-2022-98456',
      description: 'Cloud architecture and deployment certification.',
      showInDomain1: true,
      showInDomain2: true,
      showInDomain3: false,
    ));

    // Add Skills
    final skills = [
      Skill(name: 'Product Design', endorsements: 48, showInDomain1: false, showInDomain2: false, showInDomain3: true),
      Skill(name: 'UX Research', endorsements: 35, showInDomain1: false, showInDomain2: false, showInDomain3: true),
      Skill(name: 'Design Systems', endorsements: 42, showInDomain1: true, showInDomain2: false, showInDomain3: true),
      Skill(name: 'Prototyping', endorsements: 31, showInDomain1: false, showInDomain2: false, showInDomain3: true),
      Skill(name: 'Visual Design', endorsements: 29, showInDomain1: false, showInDomain2: false, showInDomain3: true),
      Skill(name: 'React', endorsements: 52, showInDomain1: true, showInDomain2: false, showInDomain3: false),
      Skill(name: 'JavaScript', endorsements: 47, showInDomain1: true, showInDomain2: false, showInDomain3: false),
      Skill(name: 'TypeScript', endorsements: 38, showInDomain1: true, showInDomain2: false, showInDomain3: false),
      Skill(name: 'Node.js', endorsements: 33, showInDomain1: true, showInDomain2: false, showInDomain3: false),
      Skill(name: 'Python', endorsements: 44, showInDomain1: true, showInDomain2: true, showInDomain3: false),
      Skill(name: 'Machine Learning', endorsements: 27, showInDomain1: false, showInDomain2: true, showInDomain3: false),
      Skill(name: 'Data Analysis', endorsements: 31, showInDomain1: false, showInDomain2: true, showInDomain3: false),
      Skill(name: 'TensorFlow', endorsements: 22, showInDomain1: false, showInDomain2: true, showInDomain3: false),
      Skill(name: 'SQL', endorsements: 36, showInDomain1: true, showInDomain2: true, showInDomain3: false),
    ];

    for (var skill in skills) {
      await db.createSkill(skill);
    }
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      home: const DashboardPage(),
    );
  }
}