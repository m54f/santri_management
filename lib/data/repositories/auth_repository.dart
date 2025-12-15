import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firestore_helper.dart';
import '../models/user_model.dart';

class AuthRepository {
  final FirestoreHelper _firestoreHelper = FirestoreHelper.instance;

  Future<User?> login(String username, String password) async {
    final querySnapshot = await _firestoreHelper.users
        .where('username', isEqualTo: username)
        .where('password_hash', isEqualTo: password)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      final data = querySnapshot.docs.first.data() as Map<String, dynamic>;
      // Ensure id is present if it wasn't in the map (it should be if migrated correctly)
      return User.fromMap(data);
    }
    return null;
  }

  Future<int> register(User user) async {
    // Generate a new integer ID if not present
    int newId = user.id ?? DateTime.now().millisecondsSinceEpoch;
    
    final newUser = User(
      id: newId,
      username: user.username,
      passwordHash: user.passwordHash,
      name: user.name,
      role: user.role,
    );

    await _firestoreHelper.users.doc(newId.toString()).set(newUser.toMap());
    return newId;
  }

  Future<List<User>> getAllUsers() async {
    final querySnapshot = await _firestoreHelper.users.get();
    return querySnapshot.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>;
      return User.fromMap(data);
    }).toList();
  }
  
  Future<int> deleteUser(int id) async {
    await _firestoreHelper.users.doc(id.toString()).delete();
    return 1; // Return 1 to simulate "rows affected"
  }
  
  Future<int> updateUser(User user) async {
    if (user.id == null) return 0;
    await _firestoreHelper.users.doc(user.id.toString()).update(user.toMap());
    return 1;
  }

  Future<bool> changePassword(int userId, String oldPassword, String newPassword) async {
    final docRef = _firestoreHelper.users.doc(userId.toString());
    final docSnapshot = await docRef.get();

    if (!docSnapshot.exists) return false;

    final data = docSnapshot.data() as Map<String, dynamic>;
    if (data['password_hash'] != oldPassword) {
      return false;
    }

    await docRef.update({'password_hash': newPassword});
    return true;
  }

  Future<void> seedDefaultAdmin() async {
    final querySnapshot = await _firestoreHelper.users
        .where('role', isEqualTo: 0)
        .limit(1)
        .get();

    if (querySnapshot.docs.isEmpty) {
      // Create default admin
      final adminUser = User(
        id: 1, // Fixed ID for default admin
        username: 'admin',
        passwordHash: 'admin123',
        name: 'Administrator',
        role: 0,
      );
      await _firestoreHelper.users.doc('1').set(adminUser.toMap());
      print('Default admin created');
    }
  }
}
