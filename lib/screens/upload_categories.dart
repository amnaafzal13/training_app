import 'package:firebase_database/firebase_database.dart';
import 'package:training_app/screens/data/all_categories.dart'; // ✅ your real path

Future<void> uploadAllCategoriesToFirebase() async {
  final ref = FirebaseDatabase.instance.ref('categories');
  
  try {
    await ref.set(ALL_CATEGORIES_DATA);
    print('✅ All categories uploaded successfully!');
  } catch (e) {
    print('❌ Upload failed: $e');
  }
}