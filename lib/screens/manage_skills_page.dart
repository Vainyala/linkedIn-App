// screens/manage_skills_page.dart
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/skill.dart';

class ManageSkillsPage extends StatefulWidget {
  const ManageSkillsPage({super.key});

  @override
  State<ManageSkillsPage> createState() => _ManageSkillsPageState();
}

class _ManageSkillsPageState extends State<ManageSkillsPage> {
  List<Skill> skills = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSkills();
  }

  Future<void> _loadSkills() async {
    setState(() => isLoading = true);
    final db = DatabaseHelper.instance;
    final loaded = await db.getSkills();
    setState(() {
      skills = loaded;
      isLoading = false;
    });
  }

  Future<void> _deleteSkill(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Skill'),
        content: const Text('Are you sure you want to delete this skill?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final db = DatabaseHelper.instance;
      await db.deleteSkill(id);
      _loadSkills();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Skill deleted successfully')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Skills'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : skills.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text(
              'No skills added yet',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Your Skills',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: skills.map((skill) => _buildSkillChip(skill)).toList(),
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),
          const Text(
            'Detailed View',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...skills.map((skill) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green.shade100,
                child: const Icon(Icons.star, color: Colors.green),
              ),
              title: Text(
                skill.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${skill.endorsements} endorsements'),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _domainChip('D1', skill.showInDomain1),
                      const SizedBox(width: 4),
                      _domainChip('D2', skill.showInDomain2),
                      const SizedBox(width: 4),
                      _domainChip('D3', skill.showInDomain3),
                    ],
                  ),
                ],
              ),
              trailing: PopupMenuButton(
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit, size: 20),
                        SizedBox(width: 8),
                        Text('Edit'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete, size: 20, color: Colors.red),
                        SizedBox(width: 8),
                        Text('Delete',
                            style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
                ],
                onSelected: (value) {
                  if (value == 'edit') {
                    _showSkillDialog(skill: skill);
                  } else if (value == 'delete') {
                    _deleteSkill(skill.id!);
                  }
                },
              ),
            ),
          )).toList(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showSkillDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Add Skill'),
      ),
    );
  }

  Widget _buildSkillChip(Skill skill) {
    return Chip(
      avatar: CircleAvatar(
        backgroundColor: Colors.green.shade600,
        child: Text(
          skill.endorsements.toString(),
          style: const TextStyle(fontSize: 10, color: Colors.white),
        ),
      ),
      label: Text(skill.name),
      onDeleted: () => _deleteSkill(skill.id!),
      deleteIcon: const Icon(Icons.close, size: 18),
    );
  }

  Widget _domainChip(String label, bool isVisible) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isVisible ? Colors.green.shade100 : Colors.red.shade100,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: isVisible ? Colors.green.shade700 : Colors.red.shade700,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showSkillDialog({Skill? skill}) {
    final isEdit = skill != null;
    final nameController = TextEditingController(text: skill?.name ?? '');
    final endorsementsController = TextEditingController(
      text: skill?.endorsements.toString() ?? '0',
    );

    bool domain1 = skill?.showInDomain1 ?? true;
    bool domain2 = skill?.showInDomain2 ?? true;
    bool domain3 = skill?.showInDomain3 ?? true;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(isEdit ? 'Edit Skill' : 'Add Skill'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Skill Name *',
                    hintText: 'e.g., JavaScript, Design Thinking',
                    border: OutlineInputBorder(),
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: endorsementsController,
                  decoration: const InputDecoration(
                    labelText: 'Endorsements',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Show in Domains:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                CheckboxListTile(
                  title: const Text('App Development'),
                  value: domain1,
                  onChanged: (val) => setState(() => domain1 = val!),
                ),
                CheckboxListTile(
                  title: const Text('Accountant'),
                  value: domain2,
                  onChanged: (val) => setState(() => domain2 = val!),
                ),
                CheckboxListTile(
                  title: const Text('UI/UX Design'),
                  value: domain3,
                  onChanged: (val) => setState(() => domain3 = val!),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nameController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter skill name')),
                  );
                  return;
                }

                final newSkill = Skill(
                  id: skill?.id,
                  name: nameController.text,
                  endorsements: int.tryParse(endorsementsController.text) ?? 0,
                  showInDomain1: domain1,
                  showInDomain2: domain2,
                  showInDomain3: domain3,
                );

                final db = DatabaseHelper.instance;
                if (isEdit) {
                  await db.updateSkill(newSkill);
                } else {
                  await db.createSkill(newSkill);
                }

                Navigator.pop(context);
                _loadSkills();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(isEdit
                          ? 'Skill updated successfully'
                          : 'Skill added successfully'),
                    ),
                  );
                }
              },
              child: Text(isEdit ? 'Update' : 'Add'),
            ),
          ],
        ),
      ),
    );
  }
}