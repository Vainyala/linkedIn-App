// import 'package:flutter/material.dart';
// import 'package:linked_in/screens/MessagePage.dart';
// import 'package:path/path.dart';
//
// class ProfilePage extends StatelessWidget {
//   const ProfilePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         leading: const Icon(Icons.arrow_back, color: Colors.black),
//         title: const Text(
//           "alex_rivera_design",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
//         ),
//         actions: const [
//           Icon(Icons.notifications_none, color: Colors.black),
//           SizedBox(width: 12),
//           Icon(Icons.more_vert, color: Colors.black),
//           SizedBox(width: 8),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _profileHeader(),
//             const SizedBox(height: 12),
//             _userInfo(),
//             const SizedBox(height: 16),
//             _actionButtons(),
//             const SizedBox(height: 16),
//             // _highlights(),
//             // const Divider(height: 1, thickness: 0.5),
//             _tabBar(),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _profileHeader() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Row(
//         children: [
//           Stack(
//             clipBehavior: Clip.none,
//             children: [
//               // Profile picture with gradient border for "Open to work"
//               Container(
//                 padding: const EdgeInsets.all(3),
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [
//                       Colors.green.shade600,
//                       Colors.green.shade400,
//                       Colors.green.shade600,
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: Container(
//                   decoration: const BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Colors.white,
//                   ),
//                   padding: const EdgeInsets.all(3),
//                   child: const CircleAvatar(
//                     radius: 40,
//                     backgroundImage: NetworkImage(
//                       'https://i.pravatar.cc/200?img=5',
//                     ),
//                   ),
//                 ),
//               ),
//               // "Open to work" badge
//               Positioned(
//                 bottom: -2,
//                 left: 0,
//                 right: 0,
//                 child: Center(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 8,
//                       vertical: 3,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.green.shade600,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.white, width: 2),
//                     ),
//                     child: const Text(
//                       'OPEN TO WORK',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 8,
//                         fontWeight: FontWeight.bold,
//                         letterSpacing: 0.3,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               // Verification checkmark
//               Positioned(
//                 top: 0,
//                 right: 0,
//                 child: Container(
//                   padding: const EdgeInsets.all(3),
//                   decoration: const BoxDecoration(
//                     color: Colors.white,
//                     shape: BoxShape.circle,
//                   ),
//                   child: Container(
//                     width: 20,
//                     height: 20,
//                     decoration: const BoxDecoration(
//                       color: Colors.blue,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.check,
//                       color: Colors.white,
//                       size: 14,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const Spacer(),
//           _Stat(title: "Connections", value: "500+"),
//           const SizedBox(width: 32),
//           _Stat(title: "Posts", value: "1.2k"),
//           const SizedBox(width: 32),
//           _Stat(title: "Views", value: "842"),
//         ],
//       ),
//     );
//   }
//
//   Widget _userInfo() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               const Text(
//                 "Alex Rivera",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//               ),
//               const SizedBox(width: 4),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: Colors.orange.shade50,
//                   borderRadius: BorderRadius.circular(4),
//                   border: Border.all(color: Colors.orange.shade200),
//                 ),
//                 child: Text(
//                   "TOP VOICE",
//                   style: TextStyle(
//                     fontSize: 9,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.orange.shade800,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 2),
//           const Text(
//             "Senior Product Designer at Linear",
//             style: TextStyle(fontSize: 14),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             "Building the future of work through minimalist systems and user-centric design paradigms.",
//             style: TextStyle(fontSize: 14),
//           ),
//           const SizedBox(height: 8),
//           Row(
//             children: [
//               Text(
//                 "Talks about ",
//                 style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
//               ),
//               const Text(
//                 "#design",
//                 style: TextStyle(fontSize: 14, color: Colors.blue),
//               ),
//               const Text(
//                 ", ",
//                 style: TextStyle(fontSize: 14),
//               ),
//               const Text(
//                 "#ux",
//                 style: TextStyle(fontSize: 14, color: Colors.blue),
//               ),
//               const Text(
//                 ", ",
//                 style: TextStyle(fontSize: 14),
//               ),
//               const Text(
//                 "#product",
//                 style: TextStyle(fontSize: 14, color: Colors.blue),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           Row(
//             children: [
//               Icon(Icons.link, size: 14, color: Colors.grey.shade600),
//               const SizedBox(width: 4),
//               const Text(
//                 "alexrivera.design",
//                 style: TextStyle(fontSize: 14, color: Colors.blue),
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 8,
//                 backgroundImage: NetworkImage('https://i.pravatar.cc/50?img=20'),
//               ),
//               const SizedBox(width: 4),
//               CircleAvatar(
//                 radius: 8,
//                 backgroundImage: NetworkImage('https://i.pravatar.cc/50?img=21'),
//               ),
//               const SizedBox(width: 6),
//               Text(
//                 "Followed by ",
//                 style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
//               ),
//               const Text(
//                 "sarah_ux",
//                 style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
//               ),
//               const Text(
//                 ", ",
//                 style: TextStyle(fontSize: 12),
//               ),
//               const Text(
//                 "mike_dev",
//                 style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
//               ),
//               Text(
//                 " and 24 others",
//                 style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _actionButtons() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         children: [
//           Expanded(
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blue,
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 padding: const EdgeInsets.symmetric(vertical: 10),
//               ),
//               onPressed: () {
//
//               },
//               child: const Text(
//                 "Connect",
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: OutlinedButton(
//               style: OutlinedButton.styleFrom(
//                 foregroundColor: Colors.black,
//                 side: BorderSide(color: Colors.grey.shade300),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 padding: const EdgeInsets.symmetric(vertical: 10),
//               ),
//               onPressed: () {
//                 Navigator.push(
//                   context as BuildContext,
//                   MaterialPageRoute(builder: (context) => const MessagePage()),
//                 );
//               },
//               child: const Text(
//                 "Message",
//                 style: TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ),
//           ),
//           const SizedBox(width: 8),
//           OutlinedButton(
//             style: OutlinedButton.styleFrom(
//               foregroundColor: Colors.black,
//               side: BorderSide(color: Colors.grey.shade300),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//               minimumSize: Size.zero,
//             ),
//             onPressed: () {},
//             child: const Icon(Icons.person_add_outlined, size: 20),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Widget _highlights() {
//   //   final items = [
//   //     {"title": "Portfolio", "icon": Icons.work_outline, "color": Colors.teal},
//   //     {"title": "Articles", "icon": Icons.article_outlined, "color": Colors.pink},
//   //     {"title": "Mentoring", "icon": Icons.school_outlined, "color": Colors.purple},
//   //     {"title": "Speaking", "icon": Icons.mic_none, "color": Colors.blue},
//   //     {"title": "New", "icon": Icons.add, "color": Colors.grey},
//   //   ];
//   //
//   //   return SizedBox(
//   //     height: 100,
//   //     child: ListView.builder(
//   //       padding: const EdgeInsets.symmetric(horizontal: 12),
//   //       scrollDirection: Axis.horizontal,
//   //       itemCount: items.length,
//   //       itemBuilder: (context, index) {
//   //         final item = items[index];
//   //         return Padding(
//   //           padding: const EdgeInsets.symmetric(horizontal: 6),
//   //           child: Column(
//   //             children: [
//   //               Container(
//   //                 width: 64,
//   //                 height: 64,
//   //                 decoration: BoxDecoration(
//   //                   shape: BoxShape.circle,
//   //                   color: (item["color"] as Color).withOpacity(0.1),
//   //                   border: Border.all(
//   //                     color: Colors.grey.shade300,
//   //                     width: 1,
//   //                   ),
//   //                 ),
//   //                 child: Icon(
//   //                   item["icon"] as IconData,
//   //                   size: 28,
//   //                   color: item["color"] as Color,
//   //                 ),
//   //               ),
//   //               const SizedBox(height: 6),
//   //               Text(
//   //                 item["title"] as String,
//   //                 style: const TextStyle(fontSize: 12),
//   //               ),
//   //             ],
//   //           ),
//   //         );
//   //       },
//   //     ),
//   //   );
//   // }
//
//   Widget _tabBar() {
//     return DefaultTabController(
//       length: 4,
//       child: Column(
//         children: [
//           TabBar(
//             indicatorColor: Colors.black,
//             indicatorWeight: 1,
//             labelColor: Colors.black,
//             unselectedLabelColor: Colors.grey,
//             tabs: const [
//               Tab(icon: Icon(Icons.grid_on, size: 24)),
//               Tab(icon: Icon(Icons.work_outline, size: 24)),
//               Tab(icon: Icon(Icons.person_outline, size: 24)),
//               Tab(icon: Icon(Icons.workspace_premium, size: 24)),
//             ],
//           ),
//           SizedBox(
//             height: 1000,
//             child: TabBarView(
//               children: [
//                 _projectsTab(),
//                 _experienceTab(),
//                 _aboutTab(),
//                 _certificatesTab(),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _projectsTab() {
//     return GridView.builder(
//       padding: const EdgeInsets.all(2),
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 3,
//         crossAxisSpacing: 2,
//         mainAxisSpacing: 2,
//       ),
//       itemCount: 9,
//       itemBuilder: (context, index) {
//         final images = [
//           'https://images.unsplash.com/photo-1507238691740-187a5b1d37b8?w=400',
//           'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=400',
//           'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=400',
//           'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=400',
//           'https://images.unsplash.com/photo-1487014679447-9f8336841d58?w=400',
//           'https://images.unsplash.com/photo-1551650975-87deedd944c3?w=400',
//           'https://images.unsplash.com/photo-1512486130939-2c4f79935e4f?w=400',
//           'https://images.unsplash.com/photo-1542744094-3a31f272c490?w=400',
//           'https://images.unsplash.com/photo-1586717791821-3f44a563fa4c?w=400',
//         ];
//         return Container(
//           color: Colors.grey.shade300,
//           child: Image.network(
//             images[index],
//             fit: BoxFit.cover,
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _experienceTab() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Experience",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 16),
//           _experienceItem(
//             company: "Linear",
//             role: "Senior Product Designer",
//             period: "Jan 2022 - Present",
//             location: "San Francisco, California • Remote",
//             description:
//             "Leading design systems and core product experiences for the high-performance engineering tool.",
//             skills: ["Design Systems", "UX Strategy"],
//             logo: Icons.square_rounded,
//             color: Colors.blue,
//           ),
//           const Divider(height: 32),
//           _experienceItem(
//             company: "Airbnb",
//             role: "UX Designer",
//             period: "May 2020 - Dec 2021",
//             location: "San Francisco, California",
//             description:
//             "Focused on host experience and mobile booking conversion flows.",
//             skills: ["UI/UX Design", "Mobile Design"],
//             logo: Icons.air,
//             color: Colors.pink,
//           ),
//           const SizedBox(height: 24),
//           const Text(
//             "Education",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 16),
//           _educationItem(
//             institution: "Rhode Island School of Design",
//             degree: "Bachelor of Fine Arts - BFA, Graphic Design",
//             period: "2016 - 2020",
//             description:
//             "Specialized in interaction design and typography. Awarded Dean's List for three consecutive years. Participated in the RISD Design Guild.",
//             logo: Icons.school,
//             color: Colors.teal,
//           ),
//           const Divider(height: 32),
//           _educationItem(
//             institution: "Stanford University",
//             degree: "Professional Certificate, HCI & Design Thinking",
//             period: "2021",
//             description:
//             "Intensive program focused on advanced user research methods and rapid prototyping techniques.",
//             logo: Icons.apartment,
//             color: Colors.red,
//           ),
//           const SizedBox(height: 24),
//           const Text(
//             "Licenses & Certifications",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 16),
//           _certificationItem(
//             title: "Advanced Design Systems Professional",
//             issuer: "Interaction Design Foundation (IDF)",
//             issueDate: "Issued March 2023",
//             expiry: "No Expiration",
//             credentialId: "Show credential",
//             logo: Icons.verified_user,
//             color: Colors.blue,
//           ),
//           const Divider(height: 24),
//           _certificationItem(
//             title: "Google UX Design Certificate",
//             issuer: "Coursera / Google",
//             issueDate: "Issued Jan 2021",
//             expiry: "No Expiration",
//             credentialId: "Show credential",
//             logo: Icons.workspace_premium,
//             color: Colors.orange,
//           ),
//           const SizedBox(height: 24),
//           const Text(
//             "Skills",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 12),
//           Wrap(
//             spacing: 8,
//             runSpacing: 8,
//             children: [
//               "Product Design",
//               "UX Research",
//               "Design Systems",
//               "Prototyping",
//               "Visual Design",
//             ]
//                 .map((e) => Chip(
//               label: Text(e),
//               backgroundColor: Colors.grey.shade100,
//               side: BorderSide(color: Colors.grey.shade300),
//             ))
//                 .toList(),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _experienceItem({
//     required String company,
//     required String role,
//     required String period,
//     required String location,
//     required String description,
//     required List<String> skills,
//     required IconData logo,
//     required Color color,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 48,
//           height: 48,
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(4),
//           ),
//           child: Icon(logo, color: color, size: 24),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 role,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 "$company • Full-time",
//                 style: const TextStyle(fontSize: 14),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 "$period • ${_calculateDuration(period)}",
//                 style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 location,
//                 style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 description,
//                 style: const TextStyle(fontSize: 14),
//               ),
//               const SizedBox(height: 8),
//               Wrap(
//                 spacing: 6,
//                 runSpacing: 6,
//                 children: skills
//                     .map((skill) => Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 8,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade100,
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         Icons.stars,
//                         size: 12,
//                         color: Colors.grey.shade600,
//                       ),
//                       const SizedBox(width: 4),
//                       Text(
//                         skill,
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey.shade700,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ))
//                     .toList(),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _educationItem({
//     required String institution,
//     required String degree,
//     required String period,
//     required String description,
//     required IconData logo,
//     required Color color,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 48,
//           height: 48,
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(4),
//           ),
//           child: Icon(logo, color: color, size: 24),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 institution,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 degree,
//                 style: const TextStyle(fontSize: 14),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 period,
//                 style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 description,
//                 style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _certificationItem({
//     required String title,
//     required String issuer,
//     required String issueDate,
//     required String expiry,
//     required String credentialId,
//     required IconData logo,
//     required Color color,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 48,
//           height: 48,
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(4),
//           ),
//           child: Icon(logo, color: color, size: 24),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 issuer,
//                 style: const TextStyle(fontSize: 14),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 issueDate,
//                 style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 expiry,
//                 style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//               ),
//               const SizedBox(height: 8),
//               OutlinedButton(
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: Colors.grey.shade700,
//                   side: BorderSide(color: Colors.grey.shade400),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 6,
//                   ),
//                   minimumSize: Size.zero,
//                   tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                 ),
//                 onPressed: () {},
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Text(
//                       credentialId,
//                       style: const TextStyle(fontSize: 13),
//                     ),
//                     const SizedBox(width: 4),
//                     Icon(Icons.open_in_new, size: 14, color: Colors.grey.shade600),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   String _calculateDuration(String period) {
//     if (period.contains("Present")) {
//       return "2 yrs 4 mos";
//     } else {
//       return "1 yr 8 mos";
//     }
//   }
//
//   Widget _aboutTab() {
//     return const SingleChildScrollView(
//       padding: EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "About",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 12),
//           Text(
//             "Passionate product designer with 5+ years of experience creating intuitive digital experiences. I believe in the power of design systems and user research to solve complex problems elegantly.\n\nCurrently leading design initiatives at Linear, where I focus on building tools that engineering teams love. Previously at Airbnb, where I contributed to improving the host and guest experience.\n\nI'm always eager to connect with fellow designers, developers, and product enthusiasts. Let's build something amazing together!",
//             style: TextStyle(fontSize: 14, height: 1.5),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _certificatesTab() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Licenses & Certifications",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 16),
//           _certificationCard(
//             title: "Advanced Design Systems Professional",
//             issuer: "Interaction Design Foundation (IDF)",
//             issueDate: "Issued March 2023",
//             expiry: "No Expiration",
//             credentialId: "IDF-ADS-2023-AR847",
//             description:
//             "Comprehensive certification covering design tokens, component architecture, accessibility standards, and documentation best practices for enterprise-level design systems.",
//             skills: ["Design Systems", "Component Libraries", "Accessibility"],
//             logo: Icons.verified_user,
//             color: Colors.blue,
//           ),
//           const Divider(height: 32),
//           _certificationCard(
//             title: "Google UX Design Certificate",
//             issuer: "Coursera / Google",
//             issueDate: "Issued Jan 2021",
//             expiry: "No Expiration",
//             credentialId: "GOOG-UX-2021-AR329",
//             description:
//             "Professional certificate program covering UX design fundamentals, user research, wireframing, prototyping, and usability testing. Completed 7-course series with hands-on projects.",
//             skills: ["UX Design", "User Research", "Prototyping"],
//             logo: Icons.workspace_premium,
//             color: Colors.orange,
//           ),
//           const Divider(height: 32),
//           _certificationCard(
//             title: "Certified Scrum Product Owner (CSPO)",
//             issuer: "Scrum Alliance",
//             issueDate: "Issued Sep 2022",
//             expiry: "Expires Sep 2024",
//             credentialId: "SA-CSPO-2022-98456",
//             description:
//             "Certification demonstrating expertise in agile product ownership, backlog management, stakeholder collaboration, and value-driven development practices.",
//             skills: ["Agile", "Product Management", "Scrum"],
//             logo: Icons.assignment_turned_in,
//             color: Colors.green,
//           ),
//           const Divider(height: 32),
//           _certificationCard(
//             title: "Adobe Certified Expert - XD",
//             issuer: "Adobe",
//             issueDate: "Issued May 2020",
//             expiry: "No Expiration",
//             credentialId: "ADOBE-XD-ACE-67234",
//             description:
//             "Expert-level certification in Adobe XD demonstrating advanced proficiency in prototyping, auto-animate, responsive resize, and plugin development.",
//             skills: ["Adobe XD", "Prototyping", "UI Design"],
//             logo: Icons.brush,
//             color: Colors.purple,
//           ),
//           const SizedBox(height: 24),
//           const Text(
//             "Honors & Awards",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 16),
//           _achievementCard(
//             title: "Design Excellence Award 2023",
//             organization: "Awwwards",
//             date: "Dec 2023",
//             description:
//             "Recognized for outstanding achievement in App dev. design innovation. Project 'Linear Workspace Redesign' received Site of the Day and Developer Award for exceptional execution.",
//             icon: Icons.emoji_events,
//             color: Colors.amber,
//           ),
//           const Divider(height: 24),
//           _achievementCard(
//             title: "Top Voice - Product Design",
//             organization: "LinkedIn",
//             date: "Mar 2023",
//             description:
//             "Selected as LinkedIn Top Voice for Product Design. Recognized for consistent high-quality content and thought leadership in design systems and UX strategy.",
//             icon: Icons.stars,
//             color: Colors.orange,
//           ),
//           const Divider(height: 24),
//           _achievementCard(
//             title: "Best Design Portfolio",
//             organization: "RISD Alumni Network",
//             date: "May 2020",
//             description:
//             "Awarded Best Senior Portfolio at Rhode Island School of Design graduation exhibition for comprehensive body of work spanning interaction design and typography.",
//             icon: Icons.school,
//             color: Colors.teal,
//           ),
//           const Divider(height: 24),
//           _achievementCard(
//             title: "Design Hackathon Winner",
//             organization: "Figma Config 2022",
//             date: "Jun 2022",
//             description:
//             "First place winner at Figma Config Design Hackathon. Led team of 4 designers to create innovative plugin for automated accessibility auditing in design files.",
//             icon: Icons.emoji_events,
//             color: Colors.purple,
//           ),
//           const SizedBox(height: 24),
//           const Text(
//             "Publications",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 16),
//           _publicationCard(
//             title: "Building Scalable Design Systems for Engineering Teams",
//             publisher: "Medium - UX Collective",
//             date: "Nov 2023",
//             description:
//             "Deep dive into creating design systems that scale with engineering teams. Covers token architecture, component APIs, and documentation strategies.",
//             views: "12.5K views",
//             icon: Icons.article,
//             color: Colors.blue,
//           ),
//           const Divider(height: 24),
//           _publicationCard(
//             title: "The Art of Minimalist Product Design",
//             publisher: "Smashing Magazine",
//             date: "Aug 2023",
//             description:
//             "Exploring principles of minimalist design in modern product development. Case studies from Linear, Stripe, and other leading tech companies.",
//             views: "8.3K views",
//             icon: Icons.article,
//             color: Colors.red,
//           ),
//           const Divider(height: 24),
//           _publicationCard(
//             title: "User Research Beyond Personas",
//             publisher: "A List Apart",
//             date: "Apr 2023",
//             description:
//             "Challenging traditional persona-based research methods and introducing behavioral journey mapping techniques for modern product teams.",
//             views: "6.7K views",
//             icon: Icons.article,
//             color: Colors.green,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _certificationCard({
//     required String title,
//     required String issuer,
//     required String issueDate,
//     required String expiry,
//     required String credentialId,
//     required String description,
//     required List<String> skills,
//     required IconData logo,
//     required Color color,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 56,
//           height: 56,
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: color.withOpacity(0.3), width: 2),
//           ),
//           child: Icon(logo, color: color, size: 28),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 issuer,
//                 style: const TextStyle(fontSize: 14),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 issueDate,
//                 style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//               ),
//               Text(
//                 expiry,
//                 style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 description,
//                 style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
//               ),
//               const SizedBox(height: 12),
//               Wrap(
//                 spacing: 6,
//                 runSpacing: 6,
//                 children: skills
//                     .map((skill) => Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 8,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade100,
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                   child: Text(
//                     skill,
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.grey.shade700,
//                     ),
//                   ),
//                 ))
//                     .toList(),
//               ),
//               const SizedBox(height: 10),
//               OutlinedButton.icon(
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: Colors.grey.shade700,
//                   side: BorderSide(color: Colors.grey.shade400),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 8,
//                   ),
//                   minimumSize: Size.zero,
//                   tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                 ),
//                 onPressed: () {},
//                 icon: Icon(Icons.link, size: 16, color: Colors.grey.shade600),
//                 label: Text(
//                   "Show credential - $credentialId",
//                   style: const TextStyle(fontSize: 12),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _achievementCard({
//     required String title,
//     required String organization,
//     required String date,
//     required String description,
//     required IconData icon,
//     required Color color,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 56,
//           height: 56,
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: color.withOpacity(0.3), width: 2),
//           ),
//           child: Icon(icon, color: color, size: 28),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 organization,
//                 style: const TextStyle(fontSize: 14),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 date,
//                 style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 description,
//                 style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _publicationCard({
//     required String title,
//     required String publisher,
//     required String date,
//     required String description,
//     required String views,
//     required IconData icon,
//     required Color color,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 56,
//           height: 56,
//           decoration: BoxDecoration(
//             color: color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: color.withOpacity(0.3), width: 2),
//           ),
//           child: Icon(icon, color: color, size: 28),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 publisher,
//                 style: const TextStyle(fontSize: 14),
//               ),
//               const SizedBox(height: 4),
//               Row(
//                 children: [
//                   Text(
//                     date,
//                     style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//                   ),
//                   const SizedBox(width: 8),
//                   Container(
//                     width: 3,
//                     height: 3,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade400,
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     views,
//                     style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 description,
//                 style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
//               ),
//               const SizedBox(height: 10),
//               OutlinedButton.icon(
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: Colors.grey.shade700,
//                   side: BorderSide(color: Colors.grey.shade400),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 8,
//                   ),
//                   minimumSize: Size.zero,
//                   tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                 ),
//                 onPressed: () {},
//                 icon: Icon(Icons.open_in_new, size: 16, color: Colors.grey.shade600),
//                 label: const Text(
//                   "Read article",
//                   style: TextStyle(fontSize: 12),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// class _Stat extends StatelessWidget {
//   final String title;
//   final String value;
//
//   const _Stat({required this.title, required this.value});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           value,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//         const SizedBox(height: 2),
//         Text(
//           title,
//           style: TextStyle(
//             color: Colors.grey.shade600,
//             fontSize: 12,
//           ),
//         ),
//       ],
//     );
//   }
// }