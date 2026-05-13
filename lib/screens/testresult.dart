import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class TestResultScreen extends StatefulWidget {
  final String testId;
  final String categoryId;

  const TestResultScreen({
    required this.testId,
    required this.categoryId,
    Key? key,
  }) : super(key: key);

  @override
  _TestResultScreenState createState() => _TestResultScreenState();
}

class _TestResultScreenState extends State<TestResultScreen> {
  User? currentUser;
  DatabaseReference? currentTestRef;
  bool isSubmitting = false;

  Map<String, dynamic> userAnswers = {
    "0": 1,
    "1": 3,
    "2": 0,
  };

  int totalQuestions = 3;
  DateTime? testStartTime;

  @override
  void initState() {
    super.initState();
    currentUser = FirebaseAuth.instance.currentUser;
    testStartTime = DateTime.now();
    updateUserActivity();
    startTest();
  }

  Future<void> updateUserActivity() async {
    if (currentUser == null) return;
    try {
      await FirebaseDatabase.instance
          .ref()
          .child('users')
          .child(currentUser!.uid)
          .update({'lastActive': ServerValue.timestamp});
      debugPrint("User activity updated");
    } catch (e) {
      debugPrint("Error updating activity: $e");
    }
  }

  Future<void> startTest() async {
    currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null || currentUser!.uid.isEmpty) {
      debugPrint("ERROR: No logged-in user, cannot start test");
      return;
    }

    try {
      // Create reference for test results
      final testResultsRef = FirebaseDatabase.instance
          .ref()
          .child('testResults')
          .child(currentUser!.uid);

      // Check if testResults node exists and is properly structured
      final snapshot = await testResultsRef.get();
      
      if (snapshot.exists && snapshot.value is String) {
        // If node exists but is a string (like ""), we need to properly initialize it
        debugPrint("Fixing testResults node structure...");
        await testResultsRef.set({}); // Initialize as empty object
      }

      // Now create the category and test references
      final categoryRef = testResultsRef.child(widget.categoryId);
      currentTestRef = categoryRef.push();

      debugPrint("Writing to: ${currentTestRef!.path}");
      // Should be: testResults/ABC123/warehouse/-pushKey

      // Initial test data
      final testData = {
        'userId': currentUser!.uid,
        'uid': currentUser!.uid,
        'email': currentUser!.email ?? 'unknown',
        'categoryId': widget.categoryId,
        'testId': widget.testId,
        'status': 'inProgress',
        'startTime': ServerValue.timestamp,
        'timestamp': ServerValue.timestamp,
        'totalQuestions': totalQuestions,
        'answers': {}, // Initialize empty answers
        'score': 0,
        'percentage': '0',
      };

      await currentTestRef!.set(testData);
      await currentTestRef!.onDisconnect().update({
        'status': 'disconnected',
        'endTime': ServerValue.timestamp,
      });
      
      debugPrint("Test started: ${currentTestRef!.key}");
    } catch (e) {
      debugPrint("Error starting test: $e");
    }
  }

  int calculateScore() {
    int score = 0;
    Map<String, int> correctAnswers = {"0": 1, "1": 3, "2": 0};
    
    userAnswers.forEach((key, value) {
      if (correctAnswers[key] == value) {
        score++;
      }
    });
    return score;
  }

  Future<void> completeTest() async {
    if (currentUser == null) return;

    setState(() => isSubmitting = true);

    try {
      // Ensure we have a valid user
      currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null || currentUser!.uid.isEmpty) {
        throw Exception("No authenticated user found");
      }

      // Cancel disconnect handler
      if (currentTestRef != null) {
        await currentTestRef!.onDisconnect().cancel();
      }

      // Calculate results
      final int score = calculateScore();
      final int total = totalQuestions;
      final double percentage = total > 0 ? (score / total) * 100 : 0.0;
      final String status = percentage >= 60 ? 'Passed' : 'Failed';

      final endTime = DateTime.now();
      final startTime = testStartTime ?? endTime;
      final duration = endTime.difference(startTime);
      final timeSpent = '${duration.inMinutes.toString().padLeft(2, '0')}:'
          '${(duration.inSeconds % 60).toString().padLeft(2, '0')}';

      // If test ref doesn't exist, create it
      if (currentTestRef == null) {
        final testResultsRef = FirebaseDatabase.instance
            .ref()
            .child('testResults')
            .child(currentUser!.uid);
        
        // Initialize if needed
        final snapshot = await testResultsRef.get();
        if (!snapshot.exists || snapshot.value is String) {
          await testResultsRef.set({});
        }
        
        final categoryRef = testResultsRef.child(widget.categoryId);
        currentTestRef = categoryRef.push();
      }

      // Save detailed test results
      final testData = {
        'userId': currentUser!.uid,
        'uid': currentUser!.uid,
        'email': currentUser!.email ?? 'unknown',
        'categoryId': widget.categoryId,
        'testId': widget.testId,
        'score': score,
        'total': total,
        'totalQuestions': total,
        'percentage': percentage.toStringAsFixed(1),
        'passed': percentage >= 60,
        'status': status,
        'answers': userAnswers,
        'startTime': startTime.toUtc().toIso8601String(),
        'endTime': endTime.toUtc().toIso8601String(),
        'submittedAt': endTime.toUtc().toIso8601String(),
        'completedAt': endTime.toUtc().toIso8601String(),
        'timestamp': ServerValue.timestamp,
        'timeSpent': timeSpent,
      };

      await currentTestRef!.set(testData);
      debugPrint("✅ Test saved → ${currentTestRef!.path}");

      // Update user profile summary
      final userRef = FirebaseDatabase.instance
          .ref()
          .child('users')
          .child(currentUser!.uid);

      // Get current user data
      final userSnapshot = await userRef.get();
      Map<String, dynamic> userData = {};
      
      if (userSnapshot.exists) {
        userData = Map<String, dynamic>.from(userSnapshot.value as Map);
      }

      // Get current testsTaken count
      final currentTestsTaken = userData['testsTaken'] ?? 0;
      
      // Prepare update data
      final Map<String, dynamic> userUpdateData = {
        'lastActive': ServerValue.timestamp,
        'lastTestDate': endTime.toUtc().toIso8601String(),
        'lastTestCategory': widget.categoryId,
        'lastTestScore': score,
        'lastTestTotal': total,
        'lastTestPercentage': percentage.toStringAsFixed(1),
        'lastTestStatus': status,
        'lastTestTimeSpent': timeSpent,
        'lastTestId': widget.testId,
        'testsTaken': (currentTestsTaken as int) + 1,
      };

      // Only add these if they don't exist or need updating
      if (!userData.containsKey('display_name')) {
        userUpdateData['display_name'] = currentUser!.displayName ?? 'User';
      }
      if (!userData.containsKey('role')) {
        userUpdateData['role'] = 'user';
      }
      if (!userData.containsKey('status')) {
        userUpdateData['status'] = 'online';
      }

      await userRef.update(userUpdateData);
      debugPrint("✅ User profile updated for ${currentUser!.uid}");

      if (!mounted) return;

      // Show success dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          title: const Text("Test Submitted"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Score: $score/$total"),
              Text("Percentage: ${percentage.toStringAsFixed(1)}%"),
              Text("Status: $status"),
              const SizedBox(height: 10),
              const Text("Your test has been submitted successfully."),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(); // Go back to previous screen
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } catch (e) {
      debugPrint("❌ Error completing test: $e");
      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error submitting test: $e"),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
          action: SnackBarAction(
            label: 'Retry',
            textColor: Colors.white,
            onPressed: completeTest,
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Test in Progress"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Test Information",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text("Test ID: ${widget.testId}"),
                    Text("Category: ${widget.categoryId}"),
                    Text("Questions: $totalQuestions"),
                    if (testStartTime != null) ...[
                      const SizedBox(height: 5),
                      Text("Started: ${_formatTime(testStartTime!)}"),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: totalQuestions,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      title: Text("Question ${index + 1}"),
                      subtitle: Text("Selected: ${userAnswers[index.toString()] ?? 'Not answered'}"),
                      trailing: userAnswers.containsKey(index.toString())
                          ? const Icon(Icons.check_circle, color: Colors.green)
                          : const Icon(Icons.radio_button_unchecked, color: Colors.grey),
                    ),
                  );
                },
              ),
            ),
            Center(
              child: ElevatedButton(
                onPressed: isSubmitting ? null : completeTest,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  minimumSize: const Size(200, 50),
                ),
                child: isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        "Submit Test",
                        style: TextStyle(fontSize: 18),
                      ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }
}

// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_database/firebase_database.dart';

// class TestResultScreen extends StatefulWidget {
//   final String testId;
//   final String categoryId;

//   const TestResultScreen({
//     required this.testId,
//     required this.categoryId,
//     Key? key,
//   }) : super(key: key);

//   @override
//   State<TestResultScreen> createState() => _TestResultScreenState();
// }

// class _TestResultScreenState extends State<TestResultScreen> {
//   User? currentUser;
//   DatabaseReference? currentTestRef;
//   bool isSubmitting = false;

//   // ── Replace with your real answers logic ──
//   Map<String, dynamic> userAnswers = {"0": 1, "1": 3, "2": 0};

//   int totalQuestions = 3;

//   @override
//   void initState() {
//     super.initState();
//     currentUser = FirebaseAuth.instance.currentUser;
//     updateUserActivity();
//     startTest();
//   }

//   Future<void> updateUserActivity() async {
//     if (currentUser == null) return;
//     try {
//       await FirebaseDatabase.instance
//           .ref()
//           .child('users')
//           .child(currentUser!.uid)
//           .update({'lastActive': ServerValue.timestamp});
//     } catch (e) {
//       debugPrint("Error updating lastActive: $e");
//     }
//   }

//   Future<void> startTest() async {
//     if (currentUser == null) return;

//     final categoryRef = FirebaseDatabase.instance
//         .ref()
//         .child('testResults')
//         .child(currentUser!.uid)
//         .child(widget.categoryId);

//     currentTestRef = categoryRef.push();

//     try {
//       await currentTestRef!.set({
//         'userId': currentUser!.uid,
//         'uid': currentUser!.uid,
//         'email': currentUser!.email ?? 'unknown',
//         'categoryId': widget.categoryId,
//         'testId': widget.testId,
//         'status': 'inProgress',
//         'startTime': ServerValue.timestamp,
//         'timestamp': ServerValue.timestamp,
//       });

//       await currentTestRef!.onDisconnect().remove();
//       debugPrint("Test started → ${currentTestRef!.path}");
//     } catch (e) {
//       debugPrint("Error starting test: $e");
//     }
//   }

//   int calculateScore() {
//     int score = 0;
//     const correctAnswers = {"0": 1, "1": 3, "2": 0};
//     userAnswers.forEach((key, selected) {
//       if (correctAnswers[key] == selected) score++;
//     });
//     return score;
//   }

//   Future<void> completeTest() async {
//     if (currentTestRef == null || currentUser == null) return;
//     setState(() => isSubmitting = true);

//     try {
//       await currentTestRef!.onDisconnect().cancel();

//       final score = calculateScore();
//       final total = totalQuestions;
//       final percentage = total > 0 ? (score / total) * 100 : 0.0;
//       final passed = percentage >= 60;
//       final status = passed ? 'Passed' : 'Failed';

//       final startSnap = await currentTestRef!.child('startTime').get();
//       final startMs =
//           (startSnap.value as num?)?.toInt() ??
//           DateTime.now().millisecondsSinceEpoch;
//       final startTime = DateTime.fromMillisecondsSinceEpoch(startMs);
//       final endTime = DateTime.now();
//       final duration = endTime.difference(startTime);
//       final timeSpent =
//           "${duration.inMinutes.toString().padLeft(2, '0')}:"
//           "${(duration.inSeconds % 60).toString().padLeft(2, '0')}";

//       // ── 1. Save full test result ──
//       await currentTestRef!.update({
//         'score': score,
//         'totalQuestions': total,
//         'total': total,
//         'percentage': percentage.toStringAsFixed(1),
//         'passed': passed,
//         'status': status,
//         'answers': userAnswers,
//         'startTime': startTime.toUtc().toIso8601String(),
//         'endTime': endTime.toUtc().toIso8601String(),
//         'submittedAt': endTime.toUtc().toIso8601String(),
//         'completedAt': endTime.toUtc().toIso8601String(),
//         'timestamp': ServerValue.timestamp,
//         'timeSpent': timeSpent,
//         'testId': widget.testId,
//         'categoryId': widget.categoryId,
//         'userId': currentUser!.uid,
//         'uid': currentUser!.uid,
//         'email': currentUser!.email ?? 'unknown',
//       });

//       // ── 2. Update user profile summary for instant admin visibility ──
//       final userRef = FirebaseDatabase.instance
//           .ref()
//           .child('users')
//           .child(currentUser!.uid);

//       // Fetch current testsTaken count for accurate increment
//       final userSnap = await userRef.child('testsTaken').get();
//       final currentCount = (userSnap.value as num?)?.toInt() ?? 0;

//       await userRef.update({
//         'lastActive': ServerValue.timestamp,
//         'lastTestDate': endTime.toUtc().toIso8601String(),
//         'lastTestCategory': widget.categoryId,
//         'lastTestScore': score,
//         'lastTestTotal': total,
//         'lastTestPercentage': percentage.toStringAsFixed(1),
//         'lastTestStatus': status,
//         'lastTestTimeSpent': timeSpent,
//         'lastTestId': widget.testId,
//         'testsTaken': currentCount + 1,
//       });

//       debugPrint("Test completed → ${currentTestRef!.path}");

//       if (!mounted) return;

//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (context) => AlertDialog(
//           title: Text(passed ? "🎉 Test Passed!" : "❌ Test Failed"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("Score: $score / $total"),
//               Text("Percentage: ${percentage.toStringAsFixed(1)}%"),
//               Text("Result: $status"),
//               Text("Time Spent: $timeSpent"),
//               const SizedBox(height: 12),
//               const Text("Your test has been submitted successfully."),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 Navigator.pop(context);
//               },
//               child: const Text("OK"),
//             ),
//           ],
//         ),
//       );
//     } catch (e) {
//       debugPrint("Error completing test: $e");
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Error submitting test: $e"),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } finally {
//       if (mounted) setState(() => isSubmitting = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Test in Progress"),
//         backgroundColor: Colors.blue,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "Test Information",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text("Test ID: ${widget.testId}"),
//                     Text("Category: ${widget.categoryId}"),
//                     Text("Questions: $totalQuestions"),
//                   ],
//                 ),
//               ),
//             ),
//             const Spacer(),
//             Center(
//               child: ElevatedButton(
//                 onPressed: isSubmitting ? null : completeTest,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 40,
//                     vertical: 15,
//                   ),
//                   minimumSize: const Size(220, 54),
//                 ),
//                 child: isSubmitting
//                     ? const CircularProgressIndicator(color: Colors.white)
//                     : const Text("Submit Test", style: TextStyle(fontSize: 18)),
//               ),
//             ),
//             const SizedBox(height: 40),
//           ],
//         ),
//       ),
//     );
//   }
// }
