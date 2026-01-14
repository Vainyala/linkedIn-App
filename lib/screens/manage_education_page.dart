// screens/manage_education_page.dart
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/education.dart';

class ManageEducationPage extends StatefulWidget {
  const ManageEducationPage({super.key});

  @override
  State<ManageEducationPage> createState() => _ManageEducationPageState();
}

class _ManageEducationPageState extends State<ManageEducationPage> {
  List<Education> educations = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEducations();
  }

  Future<void> _loadEducations() async {
    setState(() => isLoading = true);
    final db = DatabaseHelper.instance;
    final loaded = await db.getEducations();
    setState(() {
      educations = loaded;
      isLoading = false;
    });
  }

  Future<void> _deleteEducation(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Education'),
        content: const Text('Are you sure you want to delete this entry?'),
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
      await db.deleteEducation(id);
      _loadEducations();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Education deleted successfully')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Education'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : educations.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.school, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text(
              'No education entries yet',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: educations.length,
        itemBuilder: (context, index) {
          final edu = educations[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.teal.shade100,
                child: const Icon(Icons.school, color: Colors.teal),
              ),
              title: Text(
                edu.institution,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${edu.degree} - ${edu.fieldOfStudy}'),
                  const SizedBox(height: 4),
                  Text(
                    '${edu.startDate} - ${edu.endDate ?? "Present"}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _domainChip('D1', edu.showInDomain1),
                      const SizedBox(width: 4),
                      _domainChip('D2', edu.showInDomain2),
                      const SizedBox(width: 4),
                      _domainChip('D3', edu.showInDomain3),
                    ],
                  ),
                ],
              ),
              isThreeLine: true,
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
                    _showEducationDialog(education: edu);
                  } else if (value == 'delete') {
                    _deleteEducation(edu.id!);
                  }
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showEducationDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Add Education'),
      ),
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

  void _showEducationDialog({Education? education}) {
    final isEdit = education != null;
    final institutionController =
    TextEditingController(text: education?.institution ?? '');
    final degreeController =
    TextEditingController(text: education?.degree ?? '');
    final fieldController =
    TextEditingController(text: education?.fieldOfStudy ?? '');
    final startDateController =
    TextEditingController(text: education?.startDate ?? '');
    final endDateController =
    TextEditingController(text: education?.endDate ?? '');
    final descriptionController =
    TextEditingController(text: education?.description ?? '');
    final gradeController = TextEditingController(text: education?.grade ?? '');

    bool domain1 = education?.showInDomain1 ?? true;
    bool domain2 = education?.showInDomain2 ?? true;
    bool domain3 = education?.showInDomain3 ?? true;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(isEdit ? 'Edit Education' : 'Add Education'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: institutionController,
                  decoration: const InputDecoration(
                    labelText: 'Institution *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: degreeController,
                  decoration: const InputDecoration(
                    labelText: 'Degree *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: fieldController,
                  decoration: const InputDecoration(
                    labelText: 'Field of Study *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: startDateController,
                        decoration: const InputDecoration(
                          labelText: 'Start Date *',
                          hintText: 'YYYY',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: endDateController,
                        decoration: const InputDecoration(
                          labelText: 'End Date',
                          hintText: 'YYYY',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: gradeController,
                  decoration: const InputDecoration(
                    labelText: 'Grade/GPA',
                    border: OutlineInputBorder(),
                  ),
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
                if (institutionController.text.isEmpty ||
                    degreeController.text.isEmpty ||
                    fieldController.text.isEmpty ||
                    startDateController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Please fill all required fields')),
                  );
                  return;
                }

                final newEducation = Education(
                  id: education?.id,
                  institution: institutionController.text,
                  degree: degreeController.text,
                  fieldOfStudy: fieldController.text,
                  startDate: startDateController.text,
                  endDate: endDateController.text.isEmpty
                      ? null
                      : endDateController.text,
                  description: descriptionController.text.isEmpty
                      ? null
                      : descriptionController.text,
                  grade: gradeController.text.isEmpty
                      ? null
                      : gradeController.text,
                  showInDomain1: domain1,
                  showInDomain2: domain2,
                  showInDomain3: domain3,
                );

                final db = DatabaseHelper.instance;
                if (isEdit) {
                  await db.updateEducation(newEducation);
                } else {
                  await db.createEducation(newEducation);
                }

                Navigator.pop(context);
                _loadEducations();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(isEdit
                          ? 'Education updated successfully'
                          : 'Education added successfully'),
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