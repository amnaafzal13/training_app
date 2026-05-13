import 'package:firebase_database/firebase_database.dart';

class DatabaseService {
  DatabaseService();

  Future<void> initialize() async {
    try {
     FirebaseDatabase.instance.setPersistenceEnabled(true);
    FirebaseDatabase.instance.setPersistenceEnabled(true);
FirebaseDatabase.instance.setPersistenceCacheSizeBytes(10000000);
      print('Database initialized with persistence');
    } catch (e) {
      print('Database initialization error: $e');
    }
  }

  Future<void> saveData(String path, Map<String, dynamic> data) async {
    await FirebaseDatabase.instance.ref().child(path).set(data);
  }

  Future<Map<String, dynamic>?> getData(String path) async {
    final snapshot = await FirebaseDatabase.instance.ref().child(path).get();
    if (snapshot.exists) {
      return Map<String, dynamic>.from(snapshot.value as Map);
    }
    return null;
  }
}
