// screens/profile_view_page.dart
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/user_profile.dart';
import '../models/education.dart';
import '../models/experience.dart';
import '../models/project.dart';
import '../models/certification.dart';
import '../models/skill.dart';
import '../models/domain_portfolio.dart';
import 'MessagePage.dart';

class ProfileViewPage extends StatefulWidget {
  final int domainId;

  const ProfileViewPage({super.key, required this.domainId});

  @override
  State<ProfileViewPage> createState() => _ProfileViewPageState();
}

class _ProfileViewPageState extends State<ProfileViewPage> {
  UserProfile? profile;
  DomainPortfolio? domain;
  List<Education> educations = [];
  List<Experience> experiences = [];
  List<Project> projects = [];
  List<Certification> certifications = [];
  List<Skill> skills = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final db = DatabaseHelper.instance;

    final loadedProfile = await db.getUserProfile();
    final loadedDomain = await db.getDomainPortfolio(widget.domainId);
    final loadedEducations = await db.getEducations(domainId: widget.domainId);
    final loadedExperiences = await db.getExperiences(
      domainId: widget.domainId,
    );
    final loadedProjects = await db.getProjects(domainId: widget.domainId);
    final loadedCertifications = await db.getCertifications(
      domainId: widget.domainId,
    );
    final loadedSkills = await db.getSkills(domainId: widget.domainId);

    setState(() {
      profile = loadedProfile;
      domain = loadedDomain;
      educations = loadedEducations;
      experiences = loadedExperiences;
      projects = loadedProjects;
      certifications = loadedCertifications;
      skills = loadedSkills;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (profile == null) {
      return const Scaffold(body: Center(child: Text('No profile found')));
    }

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          profile!.username,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          // Container(
          //   margin: const EdgeInsets.only(right: 8),
          //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          //   decoration: BoxDecoration(
          //     color: Colors.blue.shade50,
          //     borderRadius: BorderRadius.circular(20),
          //     border: Border.all(color: Colors.blue.shade200),
          //   ),
          //   child: Text(
          //     domain?.name ?? 'Portfolio',
          //     style: TextStyle(
          //       fontSize: 12,
          //       fontWeight: FontWeight.bold,
          //       color: Colors.blue.shade700,
          //     ),
          //   ),
          // ),
          const Icon(Icons.notifications_none, color: Colors.black),
          const SizedBox(width: 8),
          const Icon(Icons.more_vert, color: Colors.black),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 12),
            _buildUserInfo(),
            const SizedBox(height: 16),
            _buildActionButtons(),
            const SizedBox(height: 16),
            // _buildHighlights(),
            // const Divider(height: 1, thickness: 0.5),
            _buildTabBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: profile!.isOpenToWork
                      ? LinearGradient(
                          colors: [
                            Colors.green.shade600,
                            Colors.green.shade400,
                            Colors.green.shade600,
                          ],
                        )
                      : null,
                  color: profile!.isOpenToWork ? null : Colors.grey.shade300,
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  padding: const EdgeInsets.all(3),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundImage: profile!.profileImageUrl != null
                        ? NetworkImage('https://i.pravatar.cc/50?img=5')
                        : NetworkImage('https://i.pravatar.cc/50?img=5'),
                    // child: profile!.profileImageUrl == null
                    //     ? Text(
                    //   profile!.fullName[0],
                    //   style: const TextStyle(fontSize: 32),
                    // )
                    //     : null,
                  ),
                ),
              ),
              if (profile!.isOpenToWork)
                Positioned(
                  bottom: -2,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.shade600,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Text(
                        'OPEN TO WORK',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                ),
              if (profile!.isVerified)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 14,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const Spacer(),
          _buildStat(title: "Connections", value: "${profile!.connections}+"),
          const SizedBox(width: 32),
          _buildStat(title: "Posts", value: "${profile!.posts}"),
          const SizedBox(width: 32),
          _buildStat(title: "Views", value: "${profile!.views}"),
        ],
      ),
    );
  }

  Widget _buildStat({required String title, required String value}) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 2),
        Text(
          title,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildUserInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                profile!.fullName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (profile!.topVoiceBadge != null) ...[
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: Colors.orange.shade200),
                  ),
                  child: Text(
                    profile!.topVoiceBadge!,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange.shade800,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 2),
          Text(profile!.headline, style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 8),
          Text(profile!.bio, style: const TextStyle(fontSize: 14)),
          if (profile!.websiteUrl != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.link, size: 14, color: Colors.grey.shade600),
                const SizedBox(width: 4),
                Text(
                  profile!.websiteUrl!,
                  style: const TextStyle(fontSize: 14, color: Colors.blue),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Connection request sent"),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: const Text(
                "Connect",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black,
                side: BorderSide(color: Colors.grey.shade300),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MessagePage()),
                );
              },
              child: const Text(
                "Message",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black,
              side: BorderSide(color: Colors.grey.shade300),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              minimumSize: Size.zero,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text("Connection request sent"),
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            child: const Icon(Icons.person_add_outlined, size: 20),
          ),
        ],
      ),
    );
  }

  // Widget _buildHighlights() {
  //   final items = [
  //     {"title": "Portfolio", "icon": Icons.work_outline, "color": Colors.teal},
  //     {"title": "Articles", "icon": Icons.article_outlined, "color": Colors.pink},
  //     {"title": "Projects", "icon": Icons.folder_outlined, "color": Colors.purple},
  //     {"title": "Skills", "icon": Icons.star_outline, "color": Colors.blue},
  //   ];
  //
  //   return SizedBox(
  //     height: 100,
  //     child: ListView.builder(
  //       padding: const EdgeInsets.symmetric(horizontal: 12),
  //       scrollDirection: Axis.horizontal,
  //       itemCount: items.length,
  //       itemBuilder: (context, index) {
  //         final item = items[index];
  //         return Padding(
  //           padding: const EdgeInsets.symmetric(horizontal: 6),
  //           child: Column(
  //             children: [
  //               Container(
  //                 width: 64,
  //                 height: 64,
  //                 decoration: BoxDecoration(
  //                   shape: BoxShape.circle,
  //                   color: (item["color"] as Color).withOpacity(0.1),
  //                   border: Border.all(
  //                     color: Colors.grey.shade300,
  //                     width: 1,
  //                   ),
  //                 ),
  //                 child: Icon(
  //                   item["icon"] as IconData,
  //                   size: 28,
  //                   color: item["color"] as Color,
  //                 ),
  //               ),
  //               const SizedBox(height: 6),
  //               Text(
  //                 item["title"] as String,
  //                 style: const TextStyle(fontSize: 12),
  //               ),
  //             ],
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  Widget _buildTabBar() {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          TabBar(
            indicatorColor: Colors.black,
            indicatorWeight: 1,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(icon: Icon(Icons.grid_on, size: 24)),
              Tab(icon: Icon(Icons.work_outline, size: 24)),
              Tab(icon: Icon(Icons.person_outline, size: 24)),
            ],
          ),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: TabBarView(
              children: [
                _buildProjectsTab(),
                _buildExperienceTab(),
                _buildAboutTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectsTab() {
    if (projects.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Text(
            'No projects available for this domain',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(2),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: projects.length,
      itemBuilder: (context, index) {
        return Container(
          color: Colors.primaries[index % Colors.primaries.length].shade200,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                projects[index].title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildExperienceTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (experiences.isNotEmpty) ...[
            const Text(
              "Experience",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...experiences.map((exp) => _buildExperienceCard(exp)).toList(),
          ],
          if (educations.isNotEmpty) ...[
            const SizedBox(height: 24),
            const Text(
              "Education",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...educations.map((edu) => _buildEducationCard(edu)).toList(),
          ],
          if (certifications.isNotEmpty) ...[
            const SizedBox(height: 24),
            const Text(
              "Licenses & Certifications",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...certifications
                .map((cert) => _buildCertificationCard(cert))
                .toList(),
          ],
          if (skills.isNotEmpty) ...[
            const SizedBox(height: 24),
            const Text(
              "Skills",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: skills
                  .map(
                    (skill) => Chip(
                      label: Text(skill.name),
                      backgroundColor: Colors.grey.shade100,
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildExperienceCard(Experience exp) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(Icons.work, color: Colors.blue, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exp.position,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text("${exp.company} • ${exp.employmentType}"),
                const SizedBox(height: 2),
                Text(
                  "${exp.startDate} - ${exp.endDate ?? 'Present'}",
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                if (exp.location != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    exp.location!,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                ],
                if (exp.description != null) ...[
                  const SizedBox(height: 8),
                  Text(exp.description!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationCard(Education edu) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.teal.shade100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(Icons.school, color: Colors.teal, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  edu.institution,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text("${edu.degree} - ${edu.fieldOfStudy}"),
                const SizedBox(height: 2),
                Text(
                  "${edu.startDate} - ${edu.endDate ?? 'Present'}",
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                if (edu.description != null) ...[
                  const SizedBox(height: 8),
                  Text(edu.description!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCertificationCard(Certification cert) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.purple.shade100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(Icons.verified, color: Colors.purple, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cert.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(cert.issuer),
                const SizedBox(height: 2),
                Text(
                  cert.issueDate,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                if (cert.description != null) ...[
                  const SizedBox(height: 8),
                  Text(cert.description!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "About",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(profile!.bio, style: const TextStyle(fontSize: 14, height: 1.5)),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.location_on, size: 16, color: Colors.grey.shade600),
              const SizedBox(width: 4),
              Text(
                profile!.location,
                style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
