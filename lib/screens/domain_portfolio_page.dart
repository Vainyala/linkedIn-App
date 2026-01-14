// screens/domain_portfolio_page.dart
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/domain_portfolio.dart';
import '../models/education.dart';
import '../models/experience.dart';
import '../models/project.dart';
import '../models/certification.dart';
import '../models/skill.dart';

class DomainPortfolioPage extends StatefulWidget {
  const DomainPortfolioPage({super.key});

  @override
  State<DomainPortfolioPage> createState() => _DomainPortfolioPageState();
}

class _DomainPortfolioPageState extends State<DomainPortfolioPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<DomainPortfolio> domains = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDomains();
  }

  Future<void> _loadDomains() async {
    final db = DatabaseHelper.instance;
    final loadedDomains = await db.getDomainPortfolios();
    setState(() {
      domains = loadedDomains;
      _tabController = TabController(length: domains.length, vsync: this);
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Domain Portfolio Settings'),
        bottom: TabBar(
          controller: _tabController,
          tabs: domains.map((domain) => Tab(text: domain.name)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: domains.map((domain) => _buildDomainTab(domain)).toList(),
      ),
    );
  }

  Widget _buildDomainTab(DomainPortfolio domain) {
    return FutureBuilder(
      future: _loadDomainData(domain.id),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = snapshot.data as Map<String, dynamic>;
        final educations = data['educations'] as List<Education>;
        final experiences = data['experiences'] as List<Experience>;
        final projects = data['projects'] as List<Project>;
        final certifications = data['certifications'] as List<Certification>;
        final skills = data['skills'] as List<Skill>;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildDomainHeader(domain),
            const SizedBox(height: 24),
            _buildSection(
              'Education',
              Icons.school,
              Colors.teal,
              educations,
                  (item) => _buildEducationItem(item as Education, domain.id),
            ),
            const SizedBox(height: 16),
            _buildSection(
              'Experience',
              Icons.work,
              Colors.blue,
              experiences,
                  (item) => _buildExperienceItem(item as Experience, domain.id),
            ),
            const SizedBox(height: 16),
            _buildSection(
              'Projects',
              Icons.folder,
              Colors.orange,
              projects,
                  (item) => _buildProjectItem(item as Project, domain.id),
            ),
            const SizedBox(height: 16),
            _buildSection(
              'Certifications',
              Icons.verified,
              Colors.purple,
              certifications,
                  (item) => _buildCertificationItem(item as Certification, domain.id),
            ),
            const SizedBox(height: 16),
            _buildSection(
              'Skills',
              Icons.star,
              Colors.green,
              skills,
                  (item) => _buildSkillItem(item as Skill, domain.id),
            ),
          ],
        );
      },
    );
  }

  Future<Map<String, dynamic>> _loadDomainData(int domainId) async {
    final db = DatabaseHelper.instance;
    return {
      'educations': await db.getEducations(),
      'experiences': await db.getExperiences(),
      'projects': await db.getProjects(),
      'certifications': await db.getCertifications(),
      'skills': await db.getSkills(),
    };
  }

  Widget _buildDomainHeader(DomainPortfolio domain) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _getColorFromHex(domain.color),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.dashboard, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        domain.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        domain.description,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 8),
            const Text(
              'Control which items appear in this portfolio by toggling the switches below.',
              style: TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
      String title,
      IconData icon,
      Color color,
      List items,
      Widget Function(dynamic) itemBuilder,
      ) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...items.map((item) => itemBuilder(item)).toList(),
      ],
    );
  }

  Widget _buildEducationItem(Education edu, int domainId) {
    bool isVisible = _getVisibility(edu, domainId);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: SwitchListTile(
        value: isVisible,
        onChanged: (val) => _toggleEducationVisibility(edu, domainId, val),
        title: Text(edu.institution),
        subtitle: Text('${edu.degree} - ${edu.fieldOfStudy}'),
      ),
    );
  }

  Widget _buildExperienceItem(Experience exp, int domainId) {
    bool isVisible = _getVisibility(exp, domainId);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: SwitchListTile(
        value: isVisible,
        onChanged: (val) => _toggleExperienceVisibility(exp, domainId, val),
        title: Text(exp.position),
        subtitle: Text(exp.company),
      ),
    );
  }

  Widget _buildProjectItem(Project project, int domainId) {
    bool isVisible = _getVisibility(project, domainId);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: SwitchListTile(
        value: isVisible,
        onChanged: (val) => _toggleProjectVisibility(project, domainId, val),
        title: Text(project.title),
        subtitle: Text(project.description, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }

  Widget _buildCertificationItem(Certification cert, int domainId) {
    bool isVisible = _getVisibility(cert, domainId);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: SwitchListTile(
        value: isVisible,
        onChanged: (val) => _toggleCertificationVisibility(cert, domainId, val),
        title: Text(cert.title),
        subtitle: Text(cert.issuer),
      ),
    );
  }

  Widget _buildSkillItem(Skill skill, int domainId) {
    bool isVisible = _getVisibility(skill, domainId);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: SwitchListTile(
        value: isVisible,
        onChanged: (val) => _toggleSkillVisibility(skill, domainId, val),
        title: Text(skill.name),
        subtitle: Text('${skill.endorsements} endorsements'),
      ),
    );
  }

  bool _getVisibility(dynamic item, int domainId) {
    if (domainId == 1) return item.showInDomain1;
    if (domainId == 2) return item.showInDomain2;
    if (domainId == 3) return item.showInDomain3;
    return false;
  }

  Future<void> _toggleEducationVisibility(Education edu, int domainId, bool value) async {
    final updated = Education(
      id: edu.id,
      institution: edu.institution,
      degree: edu.degree,
      fieldOfStudy: edu.fieldOfStudy,
      startDate: edu.startDate,
      endDate: edu.endDate,
      description: edu.description,
      grade: edu.grade,
      showInDomain1: domainId == 1 ? value : edu.showInDomain1,
      showInDomain2: domainId == 2 ? value : edu.showInDomain2,
      showInDomain3: domainId == 3 ? value : edu.showInDomain3,
    );
    await DatabaseHelper.instance.updateEducation(updated);
    setState(() {});
  }

  Future<void> _toggleExperienceVisibility(Experience exp, int domainId, bool value) async {
    final updated = Experience(
      id: exp.id,
      company: exp.company,
      position: exp.position,
      employmentType: exp.employmentType,
      startDate: exp.startDate,
      endDate: exp.endDate,
      location: exp.location,
      description: exp.description,
      showInDomain1: domainId == 1 ? value : exp.showInDomain1,
      showInDomain2: domainId == 2 ? value : exp.showInDomain2,
      showInDomain3: domainId == 3 ? value : exp.showInDomain3,
    );
    await DatabaseHelper.instance.updateExperience(updated);
    setState(() {});
  }

  Future<void> _toggleProjectVisibility(Project project, int domainId, bool value) async {
    final updated = Project(
      id: project.id,
      title: project.title,
      description: project.description,
      projectUrl: project.projectUrl,
      startDate: project.startDate,
      endDate: project.endDate,
      technologies: project.technologies,
      showInDomain1: domainId == 1 ? value : project.showInDomain1,
      showInDomain2: domainId == 2 ? value : project.showInDomain2,
      showInDomain3: domainId == 3 ? value : project.showInDomain3,
    );
    await DatabaseHelper.instance.updateProject(updated);
    setState(() {});
  }

  Future<void> _toggleCertificationVisibility(Certification cert, int domainId, bool value) async {
    final updated = Certification(
      id: cert.id,
      title: cert.title,
      issuer: cert.issuer,
      issueDate: cert.issueDate,
      expiryDate: cert.expiryDate,
      credentialId: cert.credentialId,
      credentialUrl: cert.credentialUrl,
      description: cert.description,
      showInDomain1: domainId == 1 ? value : cert.showInDomain1,
      showInDomain2: domainId == 2 ? value : cert.showInDomain2,
      showInDomain3: domainId == 3 ? value : cert.showInDomain3,
    );
    await DatabaseHelper.instance.updateCertification(updated);
    setState(() {});
  }

  Future<void> _toggleSkillVisibility(Skill skill, int domainId, bool value) async {
    final updated = Skill(
      id: skill.id,
      name: skill.name,
      endorsements: skill.endorsements,
      showInDomain1: domainId == 1 ? value : skill.showInDomain1,
      showInDomain2: domainId == 2 ? value : skill.showInDomain2,
      showInDomain3: domainId == 3 ? value : skill.showInDomain3,
    );
    await DatabaseHelper.instance.updateSkill(updated);
    setState(() {});
  }

  Color _getColorFromHex(String? hexColor) {
    if (hexColor == null) return Colors.blue;
    return Color(int.parse(hexColor.substring(1, 7), radix: 16) + 0xFF000000);
  }
}