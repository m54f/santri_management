import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/people_provider.dart';
import '../../../providers/master_data_provider.dart';
import '../../../providers/teacher_subjects_provider.dart';
import '../../../../data/models/people_model.dart';

class TeachersScreen extends ConsumerStatefulWidget {
  const TeachersScreen({super.key});

  @override
  ConsumerState<TeachersScreen> createState() => _TeachersScreenState();
}

class _TeachersScreenState extends ConsumerState<TeachersScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final teachersAsync = ref.watch(teachersControllerProvider);

    return Scaffold(
      body: teachersAsync.when(
        data: (teachers) {
          final filteredTeachers = teachers.where((teacher) {
            final name = teacher.name?.toLowerCase() ?? '';
            final nip = teacher.nip.toLowerCase();
            final query = _searchQuery.toLowerCase();
            return name.contains(query) || nip.contains(query);
          }).toList();

          return Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    labelText: 'Search Teachers',
                    hintText: 'Search by name or NIP...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _searchController.clear();
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
              ),
              // List
              Expanded(
                child: filteredTeachers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _searchQuery.isEmpty ? Icons.person_outline : Icons.search_off,
                              size: 80,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _searchQuery.isEmpty ? 'No teachers yet' : 'No results found',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filteredTeachers.length,
                        itemBuilder: (context, index) {
                          final teacher = filteredTeachers[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              leading: const CircleAvatar(child: Icon(Icons.person)),
                              title: Text(
                                teacher.name ?? 'Unknown',
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                              subtitle: Text('NIP: ${teacher.nip}'),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.subject),
                                    color: Colors.green.shade600,
                                    tooltip: 'Assign Subjects',
                                    onPressed: () {
                                      _showAssignSubjectDialog(teacher);
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.edit_outlined),
                                    color: Colors.blue.shade600,
                                    tooltip: 'Edit',
                                    onPressed: () {
                                      _showEditDialog(teacher);
                                    },
                                  ),
                                ],
                              ),
                              onTap: () {
                                _showAssignSubjectDialog(teacher);
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAddDialog();
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Teacher'),
      ),
    );
  }

  void _showAssignSubjectDialog(Teacher teacher) {
    showDialog(
      context: context,
      builder: (dialogContext) => Consumer(
        builder: (context, ref, child) {
          final subjectsAsync = ref.watch(subjectsControllerProvider);
          final teacherSubjectsAsync = ref.watch(teacherSubjectsControllerProvider(teacher.id!));

          return AlertDialog(
            title: Text('Assign Subjects to ${teacher.name}'),
            content: SizedBox(
              width: double.maxFinite,
              height: 300,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // List of assigned subjects
                  Expanded(
                    child: teacherSubjectsAsync.when(
                      data: (assigned) => assigned.isEmpty
                          ? const Center(child: Text('No subjects assigned'))
                          : ListView.builder(
                              shrinkWrap: true,
                              itemCount: assigned.length,
                              itemBuilder: (context, index) => ListTile(
                                title: Text(assigned[index].subjectName ?? 'Unknown Subject'),
                                trailing: IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    ref
                                        .read(teacherSubjectsControllerProvider(teacher.id!).notifier)
                                        .removeSubject(assigned[index].id!);
                                  },
                                ),
                              ),
                            ),
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (e, s) => Center(child: Text('Error: $e')),
                    ),
                  ),
                  const Divider(),
                  // Add new subject button
                  subjectsAsync.when(
                    data: (subjects) => ElevatedButton.icon(
                      onPressed: () {
                        _showAddSubjectSelection(teacher, subjects);
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Assign New Subject'),
                    ),
                    loading: () => const CircularProgressIndicator(),
                    error: (e, s) => Text('Error loading subjects: $e'),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Close'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAddSubjectSelection(Teacher teacher, List<dynamic> subjects) {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Select Subject'),
        children: subjects.map((subject) => SimpleDialogOption(
          onPressed: () {
            ref.read(teacherSubjectsControllerProvider(teacher.id!).notifier)
               .assignSubject(teacher.id!, subject.id!);
            Navigator.pop(context);
          },
          child: Text(subject.name),
        )).toList(),
      ),
    );
  }

  void _showEditDialog(Teacher teacher) {
    final nameController = TextEditingController(text: teacher.name);
    final nipController = TextEditingController(text: teacher.nip);
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Teacher'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: nipController,
                decoration: const InputDecoration(
                  labelText: 'NIP',
                  prefixIcon: Icon(Icons.badge),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter NIP';
                  }
                  return null;
                },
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
            onPressed: () {
              if (formKey.currentState!.validate()) {
                ref.read(teachersControllerProvider.notifier).updateTeacher(
                      teacher.id!,
                      nameController.text.trim(),
                      nipController.text.trim(),
                    );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Teacher updated successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showAddDialog() {
    final usernameController = TextEditingController();
    final passwordController = TextEditingController();
    final nameController = TextEditingController();
    final nipController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Teacher'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(labelText: 'Username'),
              ),
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Full Name'),
              ),
              TextField(
                controller: nipController,
                decoration: const InputDecoration(labelText: 'NIP'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (usernameController.text.isNotEmpty) {
                ref.read(teachersControllerProvider.notifier).addTeacher(
                      usernameController.text,
                      passwordController.text,
                      nameController.text,
                      nipController.text,
                    );
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
