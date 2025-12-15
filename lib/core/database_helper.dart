import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('school_academic.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';

    // Users table
    await db.execute('''
      CREATE TABLE users (
        id $idType,
        username $textType UNIQUE,
        password_hash $textType,
        name TEXT,
        role INTEGER NOT NULL
      )
    ''');

    // Majors table
    await db.execute('''
      CREATE TABLE majors (
        id $idType,
        name $textType
      )
    ''');

    // Classes table
    await db.execute('''
      CREATE TABLE classes (
        id $idType,
        name $textType,
        major_id $intType,
        FOREIGN KEY (major_id) REFERENCES majors (id) ON DELETE CASCADE
      )
    ''');

    // Subjects table
    await db.execute('''
      CREATE TABLE subjects (
        id $idType,
        name $textType
      )
    ''');

    // Teachers table
    await db.execute('''
      CREATE TABLE teachers (
        id $idType,
        user_id $intType UNIQUE,
        nip TEXT,
        name TEXT,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Students table
    await db.execute('''
      CREATE TABLE students (
        id $idType,
        user_id $intType UNIQUE,
        nis TEXT,
        name TEXT,
        class_id INTEGER,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (class_id) REFERENCES classes (id) ON DELETE SET NULL
      )
    ''');

    // Teacher Subjects table
    await db.execute('''
      CREATE TABLE teacher_subjects (
        id $idType,
        teacher_id $intType,
        subject_id $intType,
        FOREIGN KEY (teacher_id) REFERENCES teachers (id) ON DELETE CASCADE,
        FOREIGN KEY (subject_id) REFERENCES subjects (id) ON DELETE CASCADE,
        UNIQUE(teacher_id, subject_id)
      )
    ''');

    // Schedules table
    await db.execute('''
      CREATE TABLE schedules (
        id $idType,
        teacher_subject_id $intType,
        class_id $intType,
        day $textType,
        start_time TEXT,
        end_time TEXT,
        FOREIGN KEY (teacher_subject_id) REFERENCES teacher_subjects (id) ON DELETE CASCADE,
        FOREIGN KEY (class_id) REFERENCES classes (id) ON DELETE CASCADE
      )
    ''');

    // Grades table
    await db.execute('''
      CREATE TABLE grades (
        id $idType,
        student_id $intType,
        subject_id $intType,
        teacher_id $intType,
        assignment REAL DEFAULT 0,
        mid_term REAL DEFAULT 0,
        final_exam REAL DEFAULT 0,
        final_score REAL,
        predicate TEXT,
        semester $textType,
        FOREIGN KEY (student_id) REFERENCES students (id) ON DELETE CASCADE,
        FOREIGN KEY (subject_id) REFERENCES subjects (id) ON DELETE CASCADE,
        FOREIGN KEY (teacher_id) REFERENCES teachers (id) ON DELETE CASCADE
      )
    ''');

    // Subject Weights table (for grade calculation)
    await db.execute('''
      CREATE TABLE subject_weights (
        id $idType,
        subject_id $intType UNIQUE,
        assignment_weight REAL DEFAULT 30.0,
        midterm_weight REAL DEFAULT 30.0,
        final_weight REAL DEFAULT 40.0,
        FOREIGN KEY (subject_id) REFERENCES subjects (id) ON DELETE CASCADE
      )
    ''');

    // Announcements table
    await db.execute('''
      CREATE TABLE announcements (
        id $idType,
        title $textType,
        content $textType,
        created_at TEXT,
        admin_id $intType,
        FOREIGN KEY (admin_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Insert default admin user
    await db.insert('users', {
      'username': 'admin',
      'password_hash': 'admin123',
      'name': 'Administrator',
      'role': 0, // Changed from 'admin' to 0
    });
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
