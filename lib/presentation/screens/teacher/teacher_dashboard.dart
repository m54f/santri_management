import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';
import '../../providers/people_provider.dart';
import '../../providers/master_data_provider.dart';
import '../../providers/teacher_subjects_provider.dart';
import '../../providers/grades_provider.dart';
import '../../../data/models/grade_model.dart';
import '../../../core/app_theme.dart';
import '../common/news_view_screen.dart';
import '../common/profile_screen.dart';

class TeacherDashboard extends ConsumerStatefulWidget {
  const TeacherDashboard({super.key});

  @override
  ConsumerState<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends ConsumerState<TeacherDashboard> {
  int _selectedIndex = 0;
  int? _selectedClassId;
  int? _selectedSubjectId;
  String? _selectedClassName;
  String? _selectedSubjectName;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getTitleForIndex(_selectedIndex)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Actions removed as they are now in tabs/profile
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'News',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }

  String _getTitleForIndex(int index) {
    switch (index) {
      case 0:
        return 'Teacher Dashboard';
      case 1:
        return 'News & Announcements';
      case 2:
        return 'Profile & Settings';
      default:
        return 'Teacher Dashboard';
    }
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildDashboardContent();
      case 1:
        return const NewsViewScreen();
      case 2:
        return const ProfileScreen();
      default:
        return _buildDashboardContent();
    }
  }

  Widget _buildDashboardContent() {
    final user = ref.watch(authControllerProvider).value;
    final teachersAsync = ref.watch(teachersControllerProvider);

    return teachersAsync.when(
      data: (teachers) {
        final teacher = teachers.firstWhere(
          (t) => t.userId == user?.id,
          orElse: () => teachers.first,
        );

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Header
                _buildWelcomeHeader(teacher.name ?? 'Teacher'),
                const SizedBox(height: 24),
                
                // Selectors
                _buildSelectors(teacher.id!),
                const SizedBox(height: 24),
                
                // Student List
                if (_selectedClassId != null && _selectedSubjectId != null)
                  _buildStudentList(teacher.id!)
                else
                  _buildEmptyState(),
              ],
            ),
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Error: $e')),
    );
  }

  Widget _buildWelcomeHeader(String name) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryBlue, AppTheme.primaryBlue.withOpacity(0.7)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.person,
              size: 32,
              color: AppTheme.primaryBlue,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome Back!',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectors(int teacherId) {
    final classesAsync = ref.watch(classesControllerProvider);
    final teacherSubjectsAsync = ref.watch(teacherSubjectsControllerProvider(teacherId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Select Class & Subject',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        
        // Class Selector
        classesAsync.when(
          data: (classes) => _buildClassSelector(classes),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Text('Error loading classes: $e'),
        ),
        
        const SizedBox(height: 16),
        
        // Subject Selector
        teacherSubjectsAsync.when(
          data: (subjects) => _buildSubjectSelector(subjects),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Text('Error loading subjects: $e'),
        ),
      ],
    );
  }

  Widget _buildClassSelector(List<dynamic> classes) {
    if (classes.isEmpty) {
      return _buildEmptyCard('No classes available', Icons.class_);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Class',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: classes.length,
            itemBuilder: (context, index) {
              final classItem = classes[index];
              final isSelected = _selectedClassId == classItem.id;
              
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedClassId = classItem.id;
                    _selectedClassName = classItem.name;
                  });
                },
                child: Container(
                  width: 140,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.primaryBlue : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppTheme.primaryBlue : Colors.grey.shade300,
                      width: 2,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppTheme.primaryBlue.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : [],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.class_,
                        size: 32,
                        color: isSelected ? Colors.white : AppTheme.primaryBlue,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        classItem.name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectSelector(List<dynamic> subjects) {
    if (subjects.isEmpty) {
      return _buildEmptyCard('No subjects assigned', Icons.subject);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Subject',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: subjects.length,
            itemBuilder: (context, index) {
              final subject = subjects[index];
              final isSelected = _selectedSubjectId == subject.subjectId;
              final colors = [
                Colors.green.shade600,
                Colors.orange.shade600,
                Colors.purple.shade600,
                Colors.teal.shade600,
              ];
              final color = colors[index % colors.length];
              
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedSubjectId = subject.subjectId;
                    _selectedSubjectName = subject.subjectName;
                  });
                },
                child: Container(
                  width: 140,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? color : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? color : Colors.grey.shade300,
                      width: 2,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: color.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : [],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.book,
                        size: 32,
                        color: isSelected ? Colors.white : color,
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          subject.subjectName ?? 'Unknown',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.white : Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyCard(String message, IconData icon) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: Colors.grey.shade400),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.school_outlined,
              size: 80,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'Select Class and Subject',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Choose a class and subject above\nto start entering grades',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentList(int teacherId) {
    final studentsAsync = ref.watch(studentsByClassProvider(_selectedClassId!));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Selected Info
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.primaryBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.info_outline, color: AppTheme.primaryBlue),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Class: $_selectedClassName • Subject: $_selectedSubjectName',
                  style: TextStyle(
                    color: AppTheme.primaryBlue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        
        // Students List
        studentsAsync.when(
          data: (students) => students.isEmpty
              ? Container(
                  padding: const EdgeInsets.all(32),
                  child: Center(
                    child: Text(
                      'No students in this class',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    final student = students[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ExpansionTile(
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.primaryBlue.withOpacity(0.1),
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: AppTheme.primaryBlue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(
                          student.name ?? 'Unknown',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text('NIS: ${student.nis}'),
                        children: [
                          _GradeInputForm(
                            studentId: student.id!,
                            subjectId: _selectedSubjectId!,
                            teacherId: teacherId,
                          ),
                        ],
                      ),
                    );
                  },
                ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Center(child: Text('Error: $e')),
        ),
      ],
    );
  }
}

class _GradeInputForm extends ConsumerStatefulWidget {
  final int studentId;
  final int subjectId;
  final int teacherId;

  const _GradeInputForm({
    required this.studentId,
    required this.subjectId,
    required this.teacherId,
  });

  @override
  ConsumerState<_GradeInputForm> createState() => _GradeInputFormState();
}

class _GradeInputFormState extends ConsumerState<_GradeInputForm> {
  final _assignmentController = TextEditingController();
  final _midController = TextEditingController();
  final _finalController = TextEditingController();
  String _selectedSemester = '1';
  Grade? _editingGrade; // Track if we're editing a grade

  @override
  void dispose() {
    _assignmentController.dispose();
    _midController.dispose();
    _finalController.dispose();
    super.dispose();
  }

  void _clearForm() {
    _assignmentController.clear();
    _midController.clear();
    _finalController.clear();
    setState(() {
      _editingGrade = null;
      _selectedSemester = '1';
    });
  }

  void _editGrade(Grade grade) {
    setState(() {
      _editingGrade = grade;
      _selectedSemester = grade.semester;
      _assignmentController.text = grade.assignment.toString();
      _midController.text = grade.midTerm.toString();
      _finalController.text = grade.finalExam.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    final existingGradesAsync = ref.watch(
      studentSubjectGradesProvider(widget.studentId, widget.subjectId),
    );

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Existing Grades List
          existingGradesAsync.when(
            data: (grades) => grades.isEmpty
                ? const SizedBox.shrink()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.history, size: 18, color: Colors.grey),
                          const SizedBox(width: 8),
                          const Text(
                            'Existing Grades',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${grades.length} semester(s)',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ...grades.map((grade) => _buildGradeCard(grade)).toList(),
                      const Divider(height: 24),
                    ],
                  ),
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
            error: (e, _) => Text('Error loading grades: $e'),
          ),

          // Input Form
          Row(
            children: [
              const Icon(Icons.calendar_today, color: Colors.grey, size: 18),
              const SizedBox(width: 8),
              const Text(
                'Semester:',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedSemester,
                      isExpanded: true,
                      items: ['1', '2', '3', '4', '5', '6'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text('Semester $value'),
                        );
                      }).toList(),
                      onChanged: _editingGrade == null
                          ? (String? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  _selectedSemester = newValue;
                                });
                              }
                            }
                          : null, // Disable when editing
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _assignmentController,
                  decoration: InputDecoration(
                    labelText: 'Assignment',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _midController,
                  decoration: InputDecoration(
                    labelText: 'Mid Term',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _finalController,
                  decoration: InputDecoration(
                    labelText: 'Final Exam',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () async {
                    try {
                      print('DEBUG: Save button clicked');
                      
                      final grade = Grade(
                        id: _editingGrade?.id,
                        studentId: widget.studentId,
                        subjectId: widget.subjectId,
                        teacherId: widget.teacherId,
                        assignment: double.tryParse(_assignmentController.text) ?? 0,
                        midTerm: double.tryParse(_midController.text) ?? 0,
                        finalExam: double.tryParse(_finalController.text) ?? 0,
                        semester: _selectedSemester,
                      );
                      
                      print('DEBUG: Grade object created: ${grade.toMap()}');
                      
                      await ref.read(gradesControllerProvider.notifier).submitGrade(grade);
                      
                      print('DEBUG: Grade submitted successfully');
                      
                      _clearForm();
                      
                      // Delay invalidation to prevent "Future already completed" error
                      await Future.delayed(const Duration(milliseconds: 100));
                      ref.invalidate(studentSubjectGradesProvider);
                      
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              _editingGrade != null
                                  ? 'Grade updated successfully!'
                                  : 'Grade for Semester $_selectedSemester saved!',
                            ),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    } catch (e, stackTrace) {
                      print('DEBUG ERROR: $e');
                      print('DEBUG STACKTRACE: $stackTrace');
                      
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error saving grade: $e'),
                            backgroundColor: Colors.red,
                            duration: const Duration(seconds: 5),
                          ),
                        );
                      }
                    }
                  },
                  icon: Icon(_editingGrade != null ? Icons.update : Icons.save),
                  label: Text(_editingGrade != null ? 'Update Grade' : 'Save Grade'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              if (_editingGrade != null) ...[
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: _clearForm,
                  child: const Text('Cancel'),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGradeCard(Grade grade) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'Sem ${grade.semester}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryBlue,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'A: ${grade.assignment} | M: ${grade.midTerm} | F: ${grade.finalExam}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Final: ${grade.finalScore?.toStringAsFixed(2) ?? '-'} (${grade.predicate ?? '-'})',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _getPredicateColor(grade.predicate),
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.edit, size: 20),
              color: Colors.blue,
              onPressed: () => _editGrade(grade),
              tooltip: 'Edit',
            ),
            IconButton(
              icon: const Icon(Icons.delete, size: 20),
              color: Colors.red,
              onPressed: () => _showDeleteDialog(grade),
              tooltip: 'Delete',
            ),
          ],
        ),
      ),
    );
  }

  Color _getPredicateColor(String? predicate) {
    switch (predicate) {
      case 'A':
        return Colors.green.shade700;
      case 'B':
        return Colors.blue.shade700;
      case 'C':
        return Colors.orange.shade700;
      case 'D':
        return Colors.red.shade700;
      case 'E':
        return Colors.red.shade900;
      default:
        return Colors.grey;
    }
  }

  void _showDeleteDialog(Grade grade) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Grade'),
        content: Text('Are you sure you want to delete the grade for Semester ${grade.semester}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await ref.read(gradesControllerProvider.notifier).deleteGrade(grade.id!);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Grade deleted successfully!'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
              ref.invalidate(studentSubjectGradesProvider);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
