// lib/screens/services/database_services.dart
import 'package:firebase_database/firebase_database.dart';

class DatabaseService {
  static final FirebaseDatabase _database = FirebaseDatabase.instance;
  
  static DatabaseReference get usersRef => _database.ref('users');
  
  // Method 1: Update user to online
  static Future<void> setUserOnline(String uid, String name) async {
    try {
      print("🔄 Setting user $name ($uid) to online");
      await usersRef.child(uid).update({
        'status': 'online',
        'name': name,
        'lastSeen': ServerValue.timestamp,
        'lastOnline': DateTime.now().toIso8601String(),
      });
      print("✅ User set to online successfully");
    } catch (e) {
      print("❌ Error in setUserOnline: $e");
      throw e;
    }
  }
  
  // Method 2: Update user to offline
  static Future<void> setUserOffline(String uid) async {
    try {
      print("🔄 Setting user $uid to offline");
      await usersRef.child(uid).update({
        'status': 'offline',
        'lastSeen': ServerValue.timestamp,
        'lastOnline': DateTime.now().toIso8601String(),
      });
      print("✅ User set to offline successfully");
    } catch (e) {
      print("❌ Error in setUserOffline: $e");
      throw e;
    }
  }
  
  // Method 3: Combined method
  static Future<void> updateUserStatus(String uid, String name, bool isOnline) async {
    if (isOnline) {
      await setUserOnline(uid, name);
    } else {
      await setUserOffline(uid);
    }
  }
}