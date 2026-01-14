// screens/manage_projects_page.dart
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/project.dart';

class ManageProjectsPage extends StatefulWidget {
  const ManageProjectsPage({super.key});

  @override
  State<ManageProjectsPage> createState() => _ManageProjectsPageState();
}

class _ManageProjectsPageState extends State<ManageProjectsPage> {
  List<Project> projects = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects() async {
    setState(() => isLoading = true);
    final db = DatabaseHelper.instance;
    final loaded = await db.getProjects();
    setState(() {
      projects = loaded;
      isLoading = false;
    });
  }

  Future<void> _deleteProject(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Project'),
        content: const Text('Are you sure you want to delete this project?'),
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
      await db.deleteProject(id);
      _loadProjects();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Project deleted successfully')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Projects'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : projects.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.folder, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text(
              'No projects yet',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final project = projects[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orange.shade100,
                child: const Icon(Icons.folder, color: Colors.orange),
              ),
              title: Text(
                project.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (project.technologies != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Tech: ${project.technologies}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                  if (project.startDate != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      '${project.startDate} - ${project.endDate ?? "Ongoing"}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _domainChip('D1', project.showInDomain1),
                      const SizedBox(width: 4),
                      _domainChip('D2', project.showInDomain2),
                      const SizedBox(width: 4),
                      _domainChip('D3', project.showInDomain3),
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
                    _showProjectDialog(project: project);
                  } else if (value == 'delete') {
                    _deleteProject(project.id!);
                  }
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showProjectDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Add Project'),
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

  void _showProjectDialog({Project? project}) {
    final isEdit = project != null;
    final titleController = TextEditingController(text: project?.title ?? '');
    final descriptionController = TextEditingController(text: project?.description ?? '');
    final projectUrlController = TextEditingController(text: project?.projectUrl ?? '');
    final startDateController = TextEditingController(text: project?.startDate ?? '');
    final endDateController = TextEditingController(text: project?.endDate ?? '');
    final technologiesController = TextEditingController(text: project?.technologies ?? '');

    bool domain1 = project?.showInDomain1 ?? true;
    bool domain2 = project?.showInDomain2 ?? true;
    bool domain3 = project?.showInDomain3 ?? true;
    bool isOngoing = project?.endDate == null;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(isEdit ? 'Edit Project' : 'Add Project'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Project Title *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description *',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: projectUrlController,
                  decoration: const InputDecoration(
                    labelText: 'Project URL',
                    hintText: 'https://',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: technologiesController,
                  decoration: const InputDecoration(
                    labelText: 'Technologies',
                    hintText: 'React, Node.js, MongoDB',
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
                          labelText: 'Start Date',
                          hintText: 'MMM YYYY',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: endDateController,
                        enabled: !isOngoing,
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
                  title: const Text('Ongoing project'),
                  value: isOngoing,
                  onChanged: (val) {
                    setState(() {
                      isOngoing = val!;
                      if (isOngoing) {
                        endDateController.clear();
                      }
                    });
                  },
                  contentPadding: EdgeInsets.zero,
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
                if (titleController.text.isEmpty ||
                    descriptionController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please fill all required fields')),
                  );
                  return;
                }

                final newProject = Project(
                  id: project?.id,
                  title: titleController.text,
                  description: descriptionController.text,
                  projectUrl: projectUrlController.text.isEmpty ? null : projectUrlController.text,
                  startDate: startDateController.text.isEmpty ? null : startDateController.text,
                  endDate: isOngoing ? null : endDateController.text.isEmpty ? null : endDateController.text,
                  technologies: technologiesController.text.isEmpty ? null : technologiesController.text,
                  showInDomain1: domain1,
                  showInDomain2: domain2,
                  showInDomain3: domain3,
                );

                final db = DatabaseHelper.instance;
                if (isEdit) {
                  await db.updateProject(newProject);
                } else {
                  await db.createProject(newProject);
                }

                Navigator.pop(context);
                _loadProjects();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(isEdit
                          ? 'Project updated successfully'
                          : 'Project added successfully'),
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