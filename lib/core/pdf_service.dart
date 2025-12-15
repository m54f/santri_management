import 'dart:typed_data';
import 'package:pdf/widgets.dart' as pw;
import '../data/models/grade_model.dart';
import '../data/models/people_model.dart';

class PdfService {
  Future<Uint8List> generateReportCard(Student student, List<Grade> grades) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Header(
                level: 0,
                child: pw.Text('Academic Report Card', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
              ),
              pw.SizedBox(height: 20),
              pw.Text('Name: ${student.name}'),
              pw.Text('NIS: ${student.nis}'),
              pw.Text('Class: ${student.className}'),
              pw.SizedBox(height: 20),
              pw.TableHelper.fromTextArray(
                context: context,
                data: <List<String>>[
                  <String>['Subject ID', 'Assignment', 'Mid Term', 'Final Exam', 'Final Score', 'Predicate'],
                  ...grades.map((grade) => [
                    grade.subjectId.toString(), // Ideally fetch subject name
                    grade.assignment.toString(),
                    grade.midTerm.toString(),
                    grade.finalExam.toString(),
                    grade.finalScore?.toStringAsFixed(2) ?? 'N/A',
                    grade.predicate ?? '-',
                  ]),
                ],
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}
