import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firestore_helper.dart';
import '../models/subject_weight_model.dart';

class SubjectWeightRepository {
  final FirestoreHelper _firestoreHelper = FirestoreHelper.instance;

  // Get all subject weights with subject names
  Future<List<SubjectWeight>> getWeights() async {
    // Fetch all subjects
    final subjectsSnapshot = await _firestoreHelper.subjects.get();
    
    // Fetch all weights
    final weightsSnapshot = await _firestoreHelper.subjectWeights.get();
    final weightsMap = <int, SubjectWeight>{};
    
    for (var doc in weightsSnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;
      final weight = SubjectWeight.fromMap(data);
      weightsMap[weight.subjectId] = weight;
    }

    return subjectsSnapshot.docs.map((doc) {
      final subjectData = doc.data() as Map<String, dynamic>;
      final subjectId = subjectData['id'] as int;
      final subjectName = subjectData['name'] as String;

      if (weightsMap.containsKey(subjectId)) {
        return weightsMap[subjectId]!.copyWith(subjectName: subjectName);
      } else {
        return SubjectWeight(
          subjectId: subjectId,
          subjectName: subjectName,
        );
      }
    }).toList();
  }

  // Get weight for specific subject
  Future<SubjectWeight?> getWeightBySubject(int subjectId) async {
    final querySnapshot = await _firestoreHelper.subjectWeights
        .where('subject_id', isEqualTo: subjectId)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      final data = querySnapshot.docs.first.data() as Map<String, dynamic>;
      return SubjectWeight.fromMap(data);
    }
    
    // Return default weights if not configured
    return SubjectWeight(subjectId: subjectId);
  }

  // Update or insert weight
  Future<void> updateWeight(SubjectWeight weight) async {
    final querySnapshot = await _firestoreHelper.subjectWeights
        .where('subject_id', isEqualTo: weight.subjectId)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      // Update existing
      final docId = querySnapshot.docs.first.id;
      await _firestoreHelper.subjectWeights.doc(docId).update(weight.toMap());
    } else {
      // Insert new
      int newId = weight.id ?? DateTime.now().millisecondsSinceEpoch;
      final newWeight = weight.copyWith(id: newId);
      await _firestoreHelper.subjectWeights.doc(newId.toString()).set(newWeight.toMap());
    }
  }

  // Delete weight configuration (will use defaults)
  Future<int> deleteWeight(int id) async {
    await _firestoreHelper.subjectWeights.doc(id.toString()).delete();
    return 1;
  }

  // Reset to defaults
  Future<void> resetToDefaults(int subjectId) async {
    final querySnapshot = await _firestoreHelper.subjectWeights
        .where('subject_id', isEqualTo: subjectId)
        .get();
    
    for (var doc in querySnapshot.docs) {
      await doc.reference.delete();
    }
  }
}
