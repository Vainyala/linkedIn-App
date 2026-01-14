// screens/manage_experience_page.dart
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/experience.dart';

class ManageExperiencePage extends StatefulWidget {
  const ManageExperiencePage({super.key});

  @override
  State<ManageExperiencePage> createState() => _ManageExperiencePageState();
}

class _ManageExperiencePageState extends State<ManageExperiencePage> {
  List<Experience> experiences = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadExperiences();
  }

  Future<void> _loadExperiences() async {
    setState(() => isLoading = true);
    final db = DatabaseHelper.instance;
    final loaded = await db.getExperiences();
    setState(() {
      experiences = loaded;
      isLoading = false;
    });
  }

  Future<void> _deleteExperience(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Experience'),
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
      await db.deleteExperience(id);
      _loadExperiences();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Experience deleted successfully')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Experience'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : experiences.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.work, size: 64, color: Colors.grey.shade400),
                      const SizedBox(height: 16),
                      const Text(
                        'No work experience yet',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: experiences.length,
                  itemBuilder: (context, index) {
                    final exp = experiences[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.blue.shade100,
                          child: const Icon(Icons.work, color: Colors.blue),
                        ),
                        title: Text(
                          exp.position,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${exp.company} • ${exp.employmentType}'),
                            const SizedBox(height: 4),
                            Text(
                              '${exp.startDate} - ${exp.endDate ?? "Present"}',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            if (exp.location != null) ...[
                              const SizedBox(height: 2),
                              Text(
                                exp.location!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                _domainChip('D1', exp.showInDomain1),
                                const SizedBox(width: 4),
                                _domainChip('D2', exp.showInDomain2),
                                const SizedBox(width: 4),
                                _domainChip('D3', exp.showInDomain3),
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
                              _showExperienceDialog(experience: exp);
                            } else if (value == 'delete') {
                              _deleteExperience(exp.id!);
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showExperienceDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Add Experience'),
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

  void _showExperienceDialog({Experience? experience}) {
    final isEdit = experience != null;
    final companyController = TextEditingController(text: experience?.company ?? '');
    final positionController = TextEditingController(text: experience?.position ?? '');
    final employmentTypeController = TextEditingController(text: experience?.employmentType ?? 'Full-time');
    final startDateController = TextEditingController(text: experience?.startDate ?? '');
    final endDateController = TextEditingController(text: experience?.endDate ?? '');
    final locationController = TextEditingController(text: experience?.location ?? '');
    final descriptionController = TextEditingController(text: experience?.description ?? '');

    bool domain1 = experience?.showInDomain1 ?? true;
    bool domain2 = experience?.showInDomain2 ?? true;
    bool domain3 = experience?.showInDomain3 ?? true;
    bool isCurrentlyWorking = experience?.endDate == null;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(isEdit ? 'Edit Experience' : 'Add Experience'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: companyController,
                  decoration: const InputDecoration(
                    labelText: 'Company *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: positionController,
                  decoration: const InputDecoration(
                    labelText: 'Position *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: employmentTypeController,
                  decoration: const InputDecoration(
                    labelText: 'Employment Type *',
                    hintText: 'Full-time, Part-time, Contract, etc.',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: locationController,
                  decoration: const InputDecoration(
                    labelText: 'Location',
                    hintText: 'City, State',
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
                          hintText: 'MMM YYYY',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: endDateController,
                        enabled: !isCurrentlyWorking,
                        decoration: const InputDecoration(
                          labelText: 'End Date',
                          hintText: 'MMM YYYY',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  title: const Text('I currently work here'),
                  value: isCurrentlyWorking,
                  onChanged: (val) {
                    setState(() {
                      isCurrentlyWorking = val!;
                      if (isCurrentlyWorking) {
                        endDateController.clear();
                      }
                    });
                  },
                  contentPadding: EdgeInsets.zero,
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
                if (companyController.text.isEmpty ||
                    positionController.text.isEmpty ||
                    employmentTypeController.text.isEmpty ||
                    startDateController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please fill all required fields')),
                  );
                  return;
                }

                final newExperience = Experience(
                  id: experience?.id,
                  company: companyController.text,
                  position: positionController.text,
                  employmentType: employmentTypeController.text,
                  startDate: startDateController.text,
                  endDate: isCurrentlyWorking ? null : endDateController.text.isEmpty ? null : endDateController.text,
                  location: locationController.text.isEmpty ? null : locationController.text,
                  description: descriptionController.text.isEmpty ? null : descriptionController.text,
                  showInDomain1: domain1,
                  showInDomain2: domain2,
                  showInDomain3: domain3,
                );

                final db = DatabaseHelper.instance;
                if (isEdit) {
                  await db.updateExperience(newExperience);
                } else {
                  await db.createExperience(newExperience);
                }

                Navigator.pop(context);
                _loadExperiences();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(isEdit
                          ? 'Experience updated successfully'
                          : 'Experience added successfully'),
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