import 'package:sqflite/sqflite.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/database_helper.dart';
import '../core/firestore_helper.dart';

class DataMigrationService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final FirestoreHelper _firestoreHelper = FirestoreHelper.instance;

  Future<void> migrateData() async {
    final db = await _dbHelper.database;

    await _migrateTable(db, 'users', _firestoreHelper.users);
    await _migrateTable(db, 'majors', _firestoreHelper.majors);
    await _migrateTable(db, 'classes', _firestoreHelper.classes);
    await _migrateTable(db, 'subjects', _firestoreHelper.subjects);
    await _migrateTable(db, 'teachers', _firestoreHelper.teachers);
    await _migrateTable(db, 'students', _firestoreHelper.students);
    await _migrateTable(db, 'teacher_subjects', _firestoreHelper.teacherSubjects);
    await _migrateTable(db, 'schedules', _firestoreHelper.schedules);
    await _migrateTable(db, 'grades', _firestoreHelper.grades);
    await _migrateTable(db, 'subject_weights', _firestoreHelper.subjectWeights);
    await _migrateTable(db, 'announcements', _firestoreHelper.announcements);
  }

  Future<void> _migrateTable(Database db, String tableName, dynamic collection) async {
    final List<Map<String, dynamic>> records = await db.query(tableName);
    
    if (records.isEmpty) return;

    WriteBatch batch = FirebaseFirestore.instance.batch();
    int count = 0;
    int totalMigrated = 0;

    for (var record in records) {
      final String id = record['id'].toString();
      final Map<String, dynamic> data = Map<String, dynamic>.from(record);
      
      batch.set(collection.doc(id), data);
      count++;

      // Commit every 500 records (Firestore limit)
      if (count >= 500) {
        await batch.commit();
        batch = FirebaseFirestore.instance.batch();
        totalMigrated += count;
        count = 0;
        print('Committed batch for $tableName');
      }
    }

    // Commit remaining
    if (count > 0) {
      await batch.commit();
      totalMigrated += count;
    }
    
    print('Migrated $totalMigrated records from $tableName');
  }
}
