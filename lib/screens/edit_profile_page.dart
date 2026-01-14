// screens/edit_profile_page.dart
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/user_profile.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  UserProfile? profile;
  bool isLoading = true;

  late TextEditingController fullNameController;
  late TextEditingController usernameController;
  late TextEditingController headlineController;
  late TextEditingController bioController;
  late TextEditingController websiteController;
  late TextEditingController locationController;
  late TextEditingController connectionsController;
  late TextEditingController postsController;
  late TextEditingController viewsController;
  late TextEditingController topVoiceController;

  bool isOpenToWork = false;
  bool isVerified = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final db = DatabaseHelper.instance;
    final loadedProfile = await db.getUserProfile();

    if (loadedProfile != null) {
      setState(() {
        profile = loadedProfile;
        fullNameController = TextEditingController(text: loadedProfile.fullName);
        usernameController = TextEditingController(text: loadedProfile.username);
        headlineController = TextEditingController(text: loadedProfile.headline);
        bioController = TextEditingController(text: loadedProfile.bio);
        websiteController = TextEditingController(text: loadedProfile.websiteUrl ?? '');
        locationController = TextEditingController(text: loadedProfile.location);
        connectionsController = TextEditingController(text: loadedProfile.connections.toString());
        postsController = TextEditingController(text: loadedProfile.posts.toString());
        viewsController = TextEditingController(text: loadedProfile.views.toString());
        topVoiceController = TextEditingController(text: loadedProfile.topVoiceBadge ?? '');
        isOpenToWork = loadedProfile.isOpenToWork;
        isVerified = loadedProfile.isVerified;
        isLoading = false;
      });
    } else {
      // Initialize with empty controllers if no profile exists
      fullNameController = TextEditingController();
      usernameController = TextEditingController();
      headlineController = TextEditingController();
      bioController = TextEditingController();
      websiteController = TextEditingController();
      locationController = TextEditingController();
      connectionsController = TextEditingController(text: '0');
      postsController = TextEditingController(text: '0');
      viewsController = TextEditingController(text: '0');
      topVoiceController = TextEditingController();
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    fullNameController.dispose();
    usernameController.dispose();
    headlineController.dispose();
    bioController.dispose();
    websiteController.dispose();
    locationController.dispose();
    connectionsController.dispose();
    postsController.dispose();
    viewsController.dispose();
    topVoiceController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final updatedProfile = UserProfile(
      id: profile?.id,
      fullName: fullNameController.text,
      username: usernameController.text,
      headline: headlineController.text,
      bio: bioController.text,
      websiteUrl: websiteController.text.isEmpty ? null : websiteController.text,
      location: locationController.text,
      connections: int.tryParse(connectionsController.text) ?? 0,
      posts: int.tryParse(postsController.text) ?? 0,
      views: int.tryParse(viewsController.text) ?? 0,
      isOpenToWork: isOpenToWork,
      isVerified: isVerified,
      topVoiceBadge: topVoiceController.text.isEmpty ? null : topVoiceController.text,
    );

    final db = DatabaseHelper.instance;
    if (profile?.id != null) {
      await db.updateUserProfile(updatedProfile);
    } else {
      await db.createUserProfile(updatedProfile);
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile saved successfully')),
      );
      Navigator.pop(context);
    }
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
        title: const Text('Edit Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _saveProfile,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Profile Image Section
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    child: Text(
                      fullNameController.text.isNotEmpty
                          ? fullNameController.text[0].toUpperCase()
                          : 'U',
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      backgroundColor: Colors.blue,
                      radius: 18,
                      child: IconButton(
                        icon: const Icon(Icons.camera_alt, size: 18, color: Colors.white),
                        onPressed: () {
                          // TODO: Implement image picker
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Image picker coming soon')),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Basic Information
            const Text(
              'Basic Information',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: fullNameController,
              decoration: const InputDecoration(
                labelText: 'Full Name *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: usernameController,
              decoration: const InputDecoration(
                labelText: 'Username *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.alternate_email),
              ),
              validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: headlineController,
              decoration: const InputDecoration(
                labelText: 'Headline *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.work),
              ),
              validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: bioController,
              decoration: const InputDecoration(
                labelText: 'Bio *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 4,
              validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: websiteController,
              decoration: const InputDecoration(
                labelText: 'Website URL',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.link),
              ),
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: locationController,
              decoration: const InputDecoration(
                labelText: 'Location *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
              validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 24),

            // Statistics
            const Text(
              'Profile Statistics',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: connectionsController,
                    decoration: const InputDecoration(
                      labelText: 'Connections',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: postsController,
                    decoration: const InputDecoration(
                      labelText: 'Posts',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: viewsController,
              decoration: const InputDecoration(
                labelText: 'Profile Views',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),

            // Badges & Status
            const Text(
              'Status & Badges',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            SwitchListTile(
              title: const Text('Open to Work'),
              subtitle: const Text('Show green ring on profile picture'),
              value: isOpenToWork,
              onChanged: (value) => setState(() => isOpenToWork = value),
            ),

            SwitchListTile(
              title: const Text('Verified'),
              subtitle: const Text('Show verification badge'),
              value: isVerified,
              onChanged: (value) => setState(() => isVerified = value),
            ),

            const SizedBox(height: 12),

            TextFormField(
              controller: topVoiceController,
              decoration: const InputDecoration(
                labelText: 'Top Voice Badge',
                hintText: 'e.g., TOP VOICE',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.star),
              ),
            ),
            const SizedBox(height: 24),

            // Save Button
            ElevatedButton(
              onPressed: _saveProfile,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Save Profile',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}