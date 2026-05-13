// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';

// class DataStorage {
//   static const String _storageKey = 'quiz_app_data';

//   // --- Singleton Pattern ---
//   static final DataStorage _instance = DataStorage._internal();
//   factory DataStorage() => _instance;
//   DataStorage._internal();

//   // --- Initial Data (Mock Database) ---
//   Map<String, dynamic> get _initialData => {
//         'users': [
//           {
//             'id': 1,
//             'name': 'Test User 1',
//             'email': 'user1@test.com',
//             'password': 'test123',
//             'role': 'user',
//             'testsTaken': [],
//             'lastActive': null,
//             'createdAt': DateTime.now().toIso8601String()
//           },
//           {
//             'id': 0,
//             'name': 'Admin User',
//             'email': 'admin123@gmail.com',
//             'password': 'admin123',
//             'role': 'admin',
//             'createdAt': DateTime.now().toIso8601String()
//           }
//         ],
//         'testResults': [],
//         'lastUpdated': DateTime.now().toIso8601String()
//       };

//   // --- Core Methods ---

//   // Initialize storage: If empty, save the initial data
//   Future<void> initStorage() async {
//     final prefs = await SharedPreferences.getInstance();
//     if (!prefs.containsKey(_storageKey)) {
//       await saveData(_initialData);
//     }
//   }

//   // Get All Data
//   Future<Map<String, dynamic>> getAllData() async {
//     final prefs = await SharedPreferences.getInstance();
//     final String? dataJson = prefs.getString(_storageKey);
//     if (dataJson != null) {
//       return jsonDecode(dataJson);
//     }
//     return _initialData;
//   }

//   // Save Data
//   Future<bool> saveData(Map<String, dynamic> data) async {
//     final prefs = await SharedPreferences.getInstance();
//     data['lastUpdated'] = DateTime.now().toIso8601String();
//     return await prefs.setString(_storageKey, jsonEncode(data));
//   }

//   // --- Helper Methods ---

//   Future<List<dynamic>> getAllUsers() async {
//     final data = await getAllData();
//     return data['users'] ?? [];
//   }

//   Future<Map<String, dynamic>?> getUserByEmail(String email) async {
//     final users = await getAllUsers();
//     try {
//       return users.firstWhere((user) => user['email'] == email);
//     } catch (e) {
//       return null;
//     }
//   }

//   // Add Test Result (Equivalent to addTestResult in JS)
//   Future<bool> addTestResult(Map<String, dynamic> result) async {
//     final data = await getAllData();
//     final List<dynamic> results = data['testResults'];
//     final List<dynamic> users = data['users'];

//     // Create result object
//     final String timestamp = DateTime.now().toIso8601String();
//     final newResult = {
//       ...result,
//       'id': DateTime.now().millisecondsSinceEpoch,
//       'submittedAt': timestamp,
//     };

//     results.add(newResult);

//     // Update User test history
//     final int userIndex = users.indexWhere((u) => u['id'] == result['userId']);
//     if (userIndex != -1) {
//       if (users[userIndex]['testsTaken'] == null) {
//         users[userIndex]['testsTaken'] = [];
//       }
//       users[userIndex]['testsTaken'].add({
//         'id': newResult['id'],
//         'category': result['category'],
//         'score': result['score'],
//         'status': result['status'],
//         'date': timestamp,
//       });
//       users[userIndex]['lastActive'] = timestamp;
//     }

//     return await saveData(data);
//   }

//   Future<bool> resetData() async {
//     return await saveData(_initialData);
//   }
// }

// // Global instance to use anywhere
// final dataStorage = DataStorage();

// import 'dart:convert';
// import 'package:flutter/foundation.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class DataStorage {
//   static const String _storageKey = 'quiz_app_data';

//   // --- Singleton Pattern ---
//   static final DataStorage _instance = DataStorage._internal();
//   factory DataStorage() => _instance;
//   DataStorage._internal();

//   // --- Initial Data ---
//   Map<String, dynamic> get _initialData => {
//         'users': [
//           {
//             'id': 1,
//             'name': 'Test User 1',
//             'email': 'user1@test.com',
//             'password': 'test123',
//             'role': 'user',
//             'testsTaken': [],
//             'lastActive': null,
//             'createdAt': DateTime.now().toIso8601String()
//           },
//           {
//             'id': 0,
//             'name': 'Admin User',
//             'email': 'admin123@gmail.com',
//             'password': 'admin123',
//             'role': 'admin',
//             'createdAt': DateTime.now().toIso8601String()
//           }
//         ],
//         'testResults': [],
//         'lastUpdated': DateTime.now().toIso8601String()
//       };

//   // --- Core Methods ---

//   Future<void> initStorage() async {
//     final prefs = await SharedPreferences.getInstance();
//     if (!prefs.containsKey(_storageKey)) {
//       await saveData(_initialData);
//     }
//   }

//   Future<Map<String, dynamic>> getAllData() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final String? dataJson = prefs.getString(_storageKey);
//       if (dataJson != null) {
//         return Map<String, dynamic>.from(jsonDecode(dataJson));
//       }
//     } catch (e) {
//       debugPrint("Error reading from storage: $e");
//     }
//     return _initialData;
//   }

//   Future<bool> saveData(Map<String, dynamic> data) async {
//     final prefs = await SharedPreferences.getInstance();
//     data['lastUpdated'] = DateTime.now().toIso8601String();
//     return await prefs.setString(_storageKey, jsonEncode(data));
//   }

//   // --- Helper Methods ---

//   Future<List<dynamic>> getAllUsers() async {
//     final data = await getAllData();
//     return List<dynamic>.from(data['users'] ?? []);
//   }

//   /// Fetches all test results for Admin Performance and Management screens.
//   Future<List<Map<String, dynamic>>> getAllTestResults() async {
//     final data = await getAllData();
//     final List<dynamic> results = data['testResults'] ?? [];
//     return results.map((item) => Map<String, dynamic>.from(item)).toList();
//   }

//   /// Deletes a user by ID and saves the updated list.
//   /// Fixes error: The method 'deleteUser' isn't defined.
//   Future<bool> deleteUser(dynamic userId) async {
//     final data = await getAllData();
//     final List<dynamic> users = List<dynamic>.from(data['users'] ?? []);
    
//     // Remove user with matching ID
//     users.removeWhere((user) => user['id'] == userId);
    
//     data['users'] = users;
//     return await saveData(data);
//   }

//   Future<Map<String, dynamic>?> getUserByEmail(String email) async {
//     final users = await getAllUsers();
//     try {
//       final user = users.firstWhere((user) => user['email'] == email);
//       return Map<String, dynamic>.from(user);
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<bool> addTestResult(Map<String, dynamic> result) async {
//     final data = await getAllData();
    
//     final List<dynamic> results = List<dynamic>.from(data['testResults'] ?? []);
//     final List<dynamic> users = List<dynamic>.from(data['users'] ?? []);

//     final String timestamp = DateTime.now().toIso8601String();
    
//     final Map<String, dynamic> newResult = Map<String, dynamic>.from(result);
//     newResult['id'] = DateTime.now().millisecondsSinceEpoch;
//     newResult['submittedAt'] = timestamp;

//     results.add(newResult);

//     final int userIndex = users.indexWhere((u) => u['id'] == result['userId']);
//     if (userIndex != -1) {
//       final Map<String, dynamic> user = Map<String, dynamic>.from(users[userIndex]);
      
//       if (user['testsTaken'] == null) {
//         user['testsTaken'] = [];
//       }
      
//       List<dynamic> testsTaken = List<dynamic>.from(user['testsTaken']);
//       testsTaken.add({
//         'id': newResult['id'],
//         'category': result['category'],
//         'score': result['score'],
//         'status': result['status'],
//         'date': timestamp,
//       });
      
//       user['testsTaken'] = testsTaken;
//       user['lastActive'] = timestamp;
      
//       users[userIndex] = user;
//     }

//     data['testResults'] = results;
//     data['users'] = users;

//     return await saveData(data);
//   }

//   Future<bool> resetData() async {
//     return await saveData(_initialData);
//   }
// }

// final dataStorage = DataStorage();
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DataStorage {
  static const String _storageKey = 'quiz_app_data';

  // --- Singleton Pattern ---
  static final DataStorage _instance = DataStorage._internal();
  factory DataStorage() => _instance;
  DataStorage._internal();

  // --- Initial Data ---
  Map<String, dynamic> get _initialData {
    final String now = DateTime.now().toIso8601String();

    return {
      'users': [
        {
          'id': 1,
          'name': 'Test User 1',
          'email': 'user1@test.com',
          'password': 'test123',
          'role': 'user',
          'testsTaken': [],
          'lastActive': null,
          'createdAt': now,
        },
        // Removed admin user
      ],
      'testResults': [],
      'questions': {
        'driver': [],
        'plumber': [],
        'electrician': [],
        'mason': [],
        'carpenter': [],
        'welder': [],
      },
      'lastUpdated': now,
    };
  }

  // --- Core Methods ---
  Future<void> initStorage() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey(_storageKey)) {
      await saveData(_initialData);
    }
  }

  Future<Map<String, dynamic>> getAllData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? dataJson = prefs.getString(_storageKey);
      if (dataJson != null) {
        return Map<String, dynamic>.from(jsonDecode(dataJson));
      }
    } catch (e) {
      debugPrint("Error reading from storage: $e");
    }
    return _initialData;
  }

  Future<bool> saveData(Map<String, dynamic> data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      data['lastUpdated'] = DateTime.now().toIso8601String();
      return await prefs.setString(_storageKey, jsonEncode(data));
    } catch (e) {
      debugPrint("Error saving data: $e");
      return false;
    }
  }

  // --- User Management Methods ---

  Future<List<dynamic>> getAllUsers() async {
    final data = await getAllData();
    return List<dynamic>.from(data['users'] ?? []);
  }

  Future<List<Map<String, dynamic>>> getAllTestResults() async {
    final data = await getAllData();
    final List<dynamic> results = data['testResults'] ?? [];
    return results.map((item) => Map<String, dynamic>.from(item)).toList();
  }

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    final users = await getAllUsers();
    try {
      final user = users.firstWhere((user) => user['email'] == email);
      return Map<String, dynamic>.from(user);
    } catch (e) {
      return null;
    }
  }

  Future<bool> addTestResult(Map<String, dynamic> result) async {
    final data = await getAllData();

    final List<dynamic> results = List<dynamic>.from(data['testResults'] ?? []);
    final List<dynamic> users = List<dynamic>.from(data['users'] ?? []);

    final String timestamp = DateTime.now().toIso8601String();

    final Map<String, dynamic> newResult = Map<String, dynamic>.from(result);
    newResult['id'] = DateTime.now().millisecondsSinceEpoch;
    newResult['submittedAt'] = timestamp;

    results.add(newResult);

    // Update user stats
    final int userIndex =
        users.indexWhere((u) => u['id'].toString() == result['userId'].toString());
    if (userIndex != -1) {
      final Map<String, dynamic> user = Map<String, dynamic>.from(users[userIndex]);

      if (user['testsTaken'] == null) {
        user['testsTaken'] = [];
      }

      List<dynamic> testsTaken = List<dynamic>.from(user['testsTaken']);
      testsTaken.add({
        'id': newResult['id'],
        'category': result['category'],
        'score': result['score'],
        'status': result['status'],
        'date': timestamp,
      });

      user['testsTaken'] = testsTaken;
      user['lastActive'] = timestamp;

      users[userIndex] = user;
    }

    data['testResults'] = results;
    data['users'] = users;

    return await saveData(data);
  }

  // --- Question Management Methods (Basic - No Question Model Dependency) ---

  /// Get all questions grouped by category (returns as dynamic)
  Future<Map<String, List<dynamic>>> getAllQuestions() async {
    final data = await getAllData();
    final Map<String, dynamic> questionsData =
        Map<String, dynamic>.from(data['questions'] ?? {});

    final Map<String, List<dynamic>> categorizedQuestions = {};

    questionsData.forEach((category, questionsList) {
      final List<dynamic> rawQuestions = List<dynamic>.from(questionsList ?? []);
      categorizedQuestions[category] = rawQuestions;
    });

    return categorizedQuestions;
  }

  /// Get questions by specific category (returns as dynamic)
  Future<List<dynamic>> getQuestionsByCategory(String category) async {
    final allQuestions = await getAllQuestions();
    return allQuestions[category] ?? [];
  }

  /// Get all questions as a flat list (returns as dynamic)
  Future<List<dynamic>> getAllQuestionsFlat() async {
    final categorizedQuestions = await getAllQuestions();
    return categorizedQuestions.values.expand((list) => list).toList();
  }

  /// Add a new question (accepts dynamic question)
  Future<bool> addQuestion(Map<String, dynamic> question) async {
    final data = await getAllData();

    // Get current questions structure
    final Map<String, dynamic> questionsData =
        Map<String, dynamic>.from(data['questions'] ?? {});

    // Get questions for the specific category
    final String category = question['category'] ?? 'general';
    final List<dynamic> categoryQuestions =
        List<dynamic>.from(questionsData[category] ?? []);

    // Add the new question
    categoryQuestions.add(question);

    // Update the questions data
    questionsData[category] = categoryQuestions;
    data['questions'] = questionsData;

    return await saveData(data);
  }

  /// Add multiple questions at once
  Future<bool> addQuestions(List<Map<String, dynamic>> questions) async {
    final data = await getAllData();
    final Map<String, dynamic> questionsData =
        Map<String, dynamic>.from(data['questions'] ?? {});

    for (final question in questions) {
      final String category = question['category'] ?? 'general';
      final List<dynamic> categoryQuestions =
          List<dynamic>.from(questionsData[category] ?? []);
      categoryQuestions.add(question);
      questionsData[category] = categoryQuestions;
    }

    data['questions'] = questionsData;
    return await saveData(data);
  }

  /// Update an existing question
  Future<bool> updateQuestion(Map<String, dynamic> updatedQuestion) async {
    final data = await getAllData();
    final Map<String, dynamic> questionsData =
        Map<String, dynamic>.from(data['questions'] ?? {});

    final String category = updatedQuestion['category'] ?? 'general';
    final List<dynamic> categoryQuestions =
        List<dynamic>.from(questionsData[category] ?? []);

    // Find and update the question
    final int? questionId = updatedQuestion['id'];
    if (questionId == null) return false;

    final int index = categoryQuestions
        .indexWhere((q) => q['id'] == questionId);

    if (index != -1) {
      categoryQuestions[index] = updatedQuestion;
      questionsData[category] = categoryQuestions;
      data['questions'] = questionsData;
      return await saveData(data);
    }

    return false;
  }

  /// Get question count by category
  Future<Map<String, int>> getQuestionCounts() async {
    final categorizedQuestions = await getAllQuestions();
    final Map<String, int> counts = {};

    categorizedQuestions.forEach((category, questions) {
      counts[category] = questions.length;
    });

    return counts;
  }

  /// Get total number of questions
  Future<int> getTotalQuestionCount() async {
    final categorizedQuestions = await getAllQuestions();
    return categorizedQuestions.values.fold<int>(0, (int total, questions) => total + (questions.length as int));
  }

  /// Get questions for a quiz (mix of English and Urdu)
  Future<List<dynamic>> getQuizQuestions(String category, int count) async {
    final List<dynamic> allQuestions = await getQuestionsByCategory(category);
    
    if (allQuestions.length <= count) {
      return allQuestions;
    }

    // Shuffle and take specified number of questions
    final List<dynamic> shuffled = List.from(allQuestions)..shuffle();
    return shuffled.take(count).toList();
  }

  // --- Statistics Methods (User-focused) ---

  Future<Map<String, dynamic>> getUserStatistics(String userId) async {
    final testResults = await getAllTestResults();
    final userResults = testResults
        .where((result) => result['userId'].toString() == userId)
        .toList();

    if (userResults.isEmpty) {
      return {
        'totalTests': 0,
        'averageScore': 0,
        'bestScore': 0,
        'categoriesTaken': [],
      };
    }

    final scores = userResults.map((r) => r['score'] as int).toList();
    final averageScore = scores.reduce((a, b) => a + b) / scores.length;
    final bestScore = scores.reduce((a, b) => a > b ? a : b);
    final categoriesTaken = userResults.map((r) => r['category'] as String).toSet().toList();

    return {
      'totalTests': userResults.length,
      'averageScore': averageScore.round(),
      'bestScore': bestScore,
      'categoriesTaken': categoriesTaken,
      'lastTestDate': userResults.last['submittedAt'],
    };
  }

  Future<List<Map<String, dynamic>>> getUserTestHistory(String userId) async {
    final testResults = await getAllTestResults();
    return testResults
        .where((result) => result['userId'].toString() == userId)
        .map((result) => Map<String, dynamic>.from(result))
        .toList();
  }

  // --- User Profile Methods ---

  Future<bool> updateUserProfile(String userId, Map<String, dynamic> updates) async {
    final data = await getAllData();
    final List<dynamic> users = List<dynamic>.from(data['users'] ?? []);

    final int userIndex = users.indexWhere((u) => u['id'].toString() == userId);
    if (userIndex != -1) {
      final Map<String, dynamic> user = Map<String, dynamic>.from(users[userIndex]);
      
      // Update only allowed fields (no role or admin fields)
      updates.forEach((key, value) {
        if (key != 'role' && key != 'id' && key != 'createdAt') {
          user[key] = value;
        }
      });

      users[userIndex] = user;
      data['users'] = users;
      return await saveData(data);
    }

    return false;
  }

  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    final users = await getAllUsers();
    try {
      final user = users.firstWhere((user) => user['id'].toString() == userId);
      final userData = Map<String, dynamic>.from(user);
      
      // Remove sensitive data
      userData.remove('password');
      
      return userData;
    } catch (e) {
      return null;
    }
  }

  // --- Backup & Restore (User-focused) ---

  /// Backup user data to a JSON string
  Future<String> backupUserData(String userId) async {
    try {
      final userProfile = await getUserProfile(userId);
      final testHistory = await getUserTestHistory(userId);
      
      final userData = {
        'profile': userProfile,
        'testHistory': testHistory,
        'backupDate': DateTime.now().toIso8601String(),
      };
      
      return jsonEncode(userData);
    } catch (e) {
      debugPrint("Error backing up user data: $e");
      return '';
    }
  }

  /// Clear user test history
  Future<bool> clearUserTestHistory(String userId) async {
    final data = await getAllData();
    final List<dynamic> testResults = List<dynamic>.from(data['testResults'] ?? []);
    
    // Remove user's test results
    testResults.removeWhere((result) => result['userId'].toString() == userId);
    
    data['testResults'] = testResults;
    return await saveData(data);
  }
}