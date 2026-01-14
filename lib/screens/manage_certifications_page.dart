// screens/manage_certifications_page.dart
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/certification.dart';

class ManageCertificationsPage extends StatefulWidget {
  const ManageCertificationsPage({super.key});

  @override
  State<ManageCertificationsPage> createState() => _ManageCertificationsPageState();
}

class _ManageCertificationsPageState extends State<ManageCertificationsPage> {
  List<Certification> certifications = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCertifications();
  }

  Future<void> _loadCertifications() async {
    setState(() => isLoading = true);
    final db = DatabaseHelper.instance;
    final loaded = await db.getCertifications();
    setState(() {
      certifications = loaded;
      isLoading = false;
    });
  }

  Future<void> _deleteCertification(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Certification'),
        content: const Text('Are you sure you want to delete this certification?'),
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
      await db.deleteCertification(id);
      _loadCertifications();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Certification deleted successfully')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Certifications'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : certifications.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.verified, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text(
              'No certifications yet',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: certifications.length,
        itemBuilder: (context, index) {
          final cert = certifications[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.purple.shade100,
                child: const Icon(Icons.verified, color: Colors.purple),
              ),
              title: Text(
                cert.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(cert.issuer),
                  const SizedBox(height: 4),
                  Text(
                    'Issued: ${cert.issueDate}${cert.expiryDate != null ? " • Expires: ${cert.expiryDate}" : ""}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  if (cert.credentialId != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      'ID: ${cert.credentialId}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _domainChip('D1', cert.showInDomain1),
                      const SizedBox(width: 4),
                      _domainChip('D2', cert.showInDomain2),
                      const SizedBox(width: 4),
                      _domainChip('D3', cert.showInDomain3),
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
                    _showCertificationDialog(certification: cert);
                  } else if (value == 'delete') {
                    _deleteCertification(cert.id!);
                  }
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCertificationDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Add Certification'),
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

  void _showCertificationDialog({Certification? certification}) {
    final isEdit = certification != null;
    final titleController = TextEditingController(text: certification?.title ?? '');
    final issuerController = TextEditingController(text: certification?.issuer ?? '');
    final issueDateController = TextEditingController(text: certification?.issueDate ?? '');
    final expiryDateController = TextEditingController(text: certification?.expiryDate ?? '');
    final credentialIdController = TextEditingController(text: certification?.credentialId ?? '');
    final credentialUrlController = TextEditingController(text: certification?.credentialUrl ?? '');
    final descriptionController = TextEditingController(text: certification?.description ?? '');

    bool domain1 = certification?.showInDomain1 ?? true;
    bool domain2 = certification?.showInDomain2 ?? true;
    bool domain3 = certification?.showInDomain3 ?? true;
    bool noExpiry = certification?.expiryDate == null;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(isEdit ? 'Edit Certification' : 'Add Certification'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Certification Title *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: issuerController,
                  decoration: const InputDecoration(
                    labelText: 'Issuing Organization *',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: issueDateController,
                        decoration: const InputDecoration(
                          labelText: 'Issue Date *',
                          hintText: 'MMM YYYY',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: expiryDateController,
                        enabled: !noExpiry,
                        decoration: const InputDecoration(
                          labelText: 'Expiry Date',
                          hintText: 'MMM YYYY',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  title: const Text('This credential does not expire'),
                  value: noExpiry,
                  onChanged: (val) {
                    setState(() {
                      noExpiry = val!;
                      if (noExpiry) {
                        expiryDateController.clear();
                      }
                    });
                  },
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: credentialIdController,
                  decoration: const InputDecoration(
                    labelText: 'Credential ID',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: credentialUrlController,
                  decoration: const InputDecoration(
                    labelText: 'Credential URL',
                    hintText: 'https://',
                    border: OutlineInputBorder(),
                  ),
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
                if (titleController.text.isEmpty ||
                    issuerController.text.isEmpty ||
                    issueDateController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please fill all required fields')),
                  );
                  return;
                }

                final newCertification = Certification(
                  id: certification?.id,
                  title: titleController.text,
                  issuer: issuerController.text,
                  issueDate: issueDateController.text,
                  expiryDate: noExpiry ? null : expiryDateController.text.isEmpty ? null : expiryDateController.text,
                  credentialId: credentialIdController.text.isEmpty ? null : credentialIdController.text,
                  credentialUrl: credentialUrlController.text.isEmpty ? null : credentialUrlController.text,
                  description: descriptionController.text.isEmpty ? null : descriptionController.text,
                  showInDomain1: domain1,
                  showInDomain2: domain2,
                  showInDomain3: domain3,
                );

                final db = DatabaseHelper.instance;
                if (isEdit) {
                  await db.updateCertification(newCertification);
                } else {
                  await db.createCertification(newCertification);
                }

                Navigator.pop(context);
                _loadCertifications();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(isEdit
                          ? 'Certification updated successfully'
                          : 'Certification added successfully'),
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