teacher 
username : guru
password : guru 

student 
username : bagus
password : bagus

# School Academic Information System (SIAKAD)

A Flutter-based Academic Information System using **SQFlite** for local data storage and **Riverpod** for state management.

## Features

### 1. Admin
- **Manage Master Data**: Majors, Classes, Subjects.
- **Manage People**: Teachers, Students.
- **Assignments**: Assign subjects to teachers.
- **Announcements**: Create and delete announcements.

### 2. Teacher
- **Dashboard**: View assigned subjects.
- **Grade Input**: Input Assignment, Mid-Term, and Final Exam grades for students in a class.

### 3. Student
- **Dashboard**: View grades.
- **Report Card**: Download academic report as PDF.

## Getting Started

### Prerequisites
- Flutter SDK installed.
- Android Studio / VS Code.

### Installation
1. Clone the repository.
2. Run `flutter pub get` to install dependencies.
3. Run `flutter pub run build_runner build` to generate Riverpod code.
4. Run the app: `flutter run`.

### Default Credentials
The app seeds an initial Admin user on first run:
- **Username**: `admin`
- **Password**: `admin123`

### How to Use
1. **Login as Admin**:
   - Create Majors (e.g., IPA, IPS).
   - Create Classes (e.g., X IPA 1).
   - Create Subjects (e.g., Mathematics).
   - Create Teachers (User + NIP).
   - Create Students (User + NIS + Class).
   - **Important**: Go to "Teachers" tab, tap on a teacher, and assign subjects to them.

2. **Login as Teacher**:
   - Use the credentials created by Admin.
   - Select a Class and Subject.
   - Input grades for students.

3. **Login as Student**:
   - Use the credentials created by Admin.
   - View grades and download PDF.

## Tech Stack
- **Flutter**: UI Framework.
- **SQFlite**: Local Database.
- **Riverpod**: State Management.
- **Printing/PDF**: Report generation.
