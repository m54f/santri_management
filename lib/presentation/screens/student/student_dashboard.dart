import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import '../../providers/auth_provider.dart';
import '../../providers/people_provider.dart';
import '../../providers/grades_provider.dart';
import '../../../core/pdf_service.dart';
import '../../../core/app_theme.dart';
import '../common/news_view_screen.dart';
import '../common/profile_screen.dart';
import 'widgets/gpa_chart_card.dart';
import '../../../data/models/grade_model.dart';

class StudentDashboard extends ConsumerStatefulWidget {
  const StudentDashboard({super.key});

  @override
  ConsumerState<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends ConsumerState<StudentDashboard> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(_getTitleForIndex(_selectedIndex)),
        // Actions removed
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
        return 'Student Dashboard';
      case 1:
        return 'News & Announcements';
      case 2:
        return 'Profile & Settings';
      default:
        return 'Student Dashboard';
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
    final studentsAsync = ref.watch(studentsControllerProvider);

    return studentsAsync.when(
      data: (students) {
        final student = students.firstWhere(
          (s) => s.userId == user?.id,
          orElse: () => students.first, // Fallback
        );

        return _StudentGradesView(student: student);
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Error: $e')),
    );
  }
}

class _StudentGradesView extends ConsumerWidget {
  final dynamic student;
  const _StudentGradesView({required this.student});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gradesAsync = ref.watch(studentGradesProvider(student.id!));

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Welcome, ${student.name}', style: Theme.of(context).textTheme.headlineSmall),
          Text('Class: ${student.className}'),
          const SizedBox(height: 20),
          
          // IP Summary Card
          gradesAsync.when(
            data: (grades) {
              if (grades.isEmpty) return const SizedBox.shrink();
              return Column(
                children: [
                  _buildIPSummary(grades),
                  const SizedBox(height: 16),
                  GPAChartCard(grades: grades.cast<Grade>()), // Add Chart here
                ],
              );
            },
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          const SizedBox(height: 16),

          Expanded(
            child: gradesAsync.when(
              data: (grades) => grades.isEmpty
                  ? const Center(child: Text('No grades available'))
                  : ListView.builder(
                      itemCount: grades.length,
                      itemBuilder: (context, index) {
                        final grade = grades[index];
                        final gradeColor = AppTheme.getGradeColor(grade.predicate);
                        
                        return Card(
                          margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: BorderSide(
                              color: gradeColor.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Grade Badge
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: gradeColor,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Text(
                                      grade.predicate ?? '-',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                // Grade Details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        grade.subjectName ?? 'Subject ID: ${grade.subjectId}',
                                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Semester ${grade.semester}',
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                              color: Colors.grey.shade600,
                                            ),
                                      ),
                                      const SizedBox(height: 8),
                                      // Score breakdown
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 4,
                                        children: [
                                          _ScoreChip(
                                            label: 'Assignment',
                                            score: grade.assignment,
                                          ),
                                          _ScoreChip(
                                            label: 'Midterm',
                                            score: grade.midTerm,
                                          ),
                                          _ScoreChip(
                                            label: 'Final Exam',
                                            score: grade.finalExam,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                // Final Score
                                Column(
                                  children: [
                                    Text(
                                      grade.finalScore?.toStringAsFixed(1) ?? 'N/A',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: gradeColor,
                                      ),
                                    ),
                                    const Text(
                                      'Final',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, s) => Center(child: Text('Error: $e')),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.print),
              label: const Text('Download Report Card (PDF)'),
              onPressed: () async {
                final grades = await ref.read(studentGradesProvider(student.id!).future);
                final pdfData = await PdfService().generateReportCard(student, grades);
                await Printing.layoutPdf(
                  onLayout: (format) async => pdfData,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIPSummary(List<dynamic> grades) {
    if (grades.isEmpty) return const SizedBox.shrink();

    double totalPoints = 0;
    int count = 0;

    for (var grade in grades) {
      if (grade.predicate != null) {
        totalPoints += _getPointsFromPredicate(grade.predicate!);
        count++;
      }
    }

    if (count == 0) return const SizedBox.shrink();

    final ip = totalPoints / count;
    final ipPredicate = _getIPPredicate(ip);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade800, Colors.blue.shade600],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Indeks Prestasi (IP)',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                ip.toStringAsFixed(2),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              ipPredicate,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _getPointsFromPredicate(String predicate) {
    switch (predicate) {
      case 'A': return 4.0;
      case 'B': return 3.0;
      case 'C': return 2.0;
      case 'D': return 1.0;
      default: return 0.0;
    }
  }

  String _getIPPredicate(double ip) {
    if (ip >= 3.51) return 'Cum Laude';
    if (ip >= 3.00) return 'Very Good';
    if (ip >= 2.50) return 'Good';
    if (ip >= 2.00) return 'Satisfactory';
    return 'Poor';
  }
}

// Helper widget for score chips
class _ScoreChip extends StatelessWidget {
  final String label;
  final double? score;

  const _ScoreChip({
    required this.label,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        '$label: ${score?.toStringAsFixed(0) ?? '-'}',
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

