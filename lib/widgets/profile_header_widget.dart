
// widgets/profile_header_widget.dart
import 'package:flutter/material.dart';
import 'package:linked_in/widgets/stat_widget.dart';
import '../models/user_profile.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final UserProfile profile;

  const ProfileHeaderWidget({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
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
                  gradient: profile.isOpenToWork
                      ? LinearGradient(
                    colors: [
                      Colors.green.shade600,
                      Colors.green.shade400,
                      Colors.green.shade600,
                    ],
                  )
                      : null,
                  color: profile.isOpenToWork ? null : Colors.grey.shade300,
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  padding: const EdgeInsets.all(3),
                  child: CircleAvatar(
                    radius: 40,
                    child: Text(
                      profile.fullName[0],
                      style: const TextStyle(fontSize: 32),
                    ),
                  ),
                ),
              ),
              if (profile.isOpenToWork)
                Positioned(
                  bottom: -2,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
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
              if (profile.isVerified)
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
                      child: const Icon(Icons.check, color: Colors.white, size: 14),
                    ),
                  ),
                ),
            ],
          ),
          const Spacer(),
          StatWidget(title: "Connections", value: "${profile.connections}+"),
          const SizedBox(width: 32),
          StatWidget(title: "Posts", value: "${profile.posts}"),
          const SizedBox(width: 32),
          StatWidget(title: "Views", value: "${profile.views}"),
        ],
      ),
    );
  }
}