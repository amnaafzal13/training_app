// // import 'dart:async';
// // import 'package:flutter/material.dart';

// // import 'dart:async';
// // import 'package:flutter/material.dart';

// // class UserTestScreen extends StatefulWidget {
// //   final String categoryId;
// //   final Map<String, dynamic> categoryData;
// //   final Map<String, dynamic> user;
// //   final String language;

// //   const UserTestScreen({
// //     super.key,
// //     required this.categoryId,
// //     required this.categoryData,
// //     required this.user,
// //     required this.language,
// //   });

// //   @override
// //   State<UserTestScreen> createState() => _UserTestScreenState();
// // }

// // class _UserTestScreenState extends State<UserTestScreen> {
// //   int currentQuestion = 0;
// //   Map<int, int> selectedAnswers = {};
// //   int timeLeft = 30 * 60;
// //   Timer? timer;
// //   bool testSubmitted = false;

// //   List get questions => widget.categoryData['questions'] ?? [];
// //   int get totalQuestions => questions.length;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startTimer();
// //   }

// //   void _startTimer() {
// //     timer = Timer.periodic(const Duration(seconds: 1), (t) {
// //       if (timeLeft > 0 && !testSubmitted) {
// //         setState(() => timeLeft--);
// //       } else {
// //         t.cancel();
// //         if (!testSubmitted) _submitTest();
// //       }
// //     });
// //   }

// //   void _submitTest() {
// //     int score = 0;
// //     for (int i = 0; i < totalQuestions; i++) {
// //       if (selectedAnswers[i] == questions[i]['correctAnswer']) {
// //         score++;
// //       }
// //     }
// //     setState(() => testSubmitted = true);

// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (_) => AlertDialog(
// //         title: Text(widget.language == 'english' ? 'Test Submitted' : 'ٹیسٹ مکمل'),
// //         content: Text(
// //           widget.language == 'english'
// //               ? 'Score: $score / $totalQuestions'
// //               : 'اسکور: $score / $totalQuestions',
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {
// //               Navigator.pop(context);
// //               Navigator.pop(context);
// //             },
// //             child: Text(widget.language == 'english' ? 'Dashboard' : 'ڈیش بورڈ'),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   String _formatTime() {
// //     final min = timeLeft ~/ 60;
// //     final sec = timeLeft % 60;
// //     return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
// //   }

// //   double get progress => totalQuestions == 0 ? 0 : selectedAnswers.length / totalQuestions;

// //   @override
// //   void dispose() {
// //     timer?.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final isUrdu = widget.language == 'urdu';
// //     final q = questions[currentQuestion];
// //     final questionText = isUrdu ? q['text'] : (q['englishText'] ?? q['text']);
// //     final options = isUrdu ? q['options'] : (q['englishOptions'] ?? q['options']);

// //     return Directionality(
// //       textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
// //       child: Scaffold(
// //         appBar: AppBar(
// //           elevation: 0,
// //           title: Text(isUrdu ? widget.categoryData['urduName'] : widget.categoryData['name']),
// //           actions: [
// //             Padding(
// //               padding: const EdgeInsets.symmetric(horizontal: 16),
// //               child: Center(child: Text(_formatTime(), style: const TextStyle(fontWeight: FontWeight.bold))),
// //             )
// //           ],
// //         ),
// //         body: Column(
// //           children: [
// //             LinearProgressIndicator(value: progress, minHeight: 6),
// //             Expanded(
// //               child: Row(
// //                 children: [
// //                   // 1. MAIN QUESTION AREA
// //                   Expanded(
// //                     child: Column(
// //                       children: [
// //                         // Question Box
// //                         Container(
// //                           width: double.infinity,
// //                           margin: const EdgeInsets.all(12),
// //                           padding: const EdgeInsets.all(16),
// //                           decoration: BoxDecoration(
// //                             color: Colors.white,
// //                             borderRadius: BorderRadius.circular(12),
// //                             boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
// //                             border: Border.all(color: Colors.grey.shade200),
// //                           ),
// //                           child: Text(
// //                             questionText,
// //                             style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
// //                           ),
// //                         ),
// //                         // Options List
// //                         Expanded(
// //                           child: ListView.builder(
// //                             padding: const EdgeInsets.symmetric(horizontal: 12),
// //                             itemCount: options.length,
// //                             physics: const ClampingScrollPhysics(),
// //                             itemBuilder: (_, index) {
// //                               final selected = selectedAnswers[currentQuestion] == index;
// //                               return GestureDetector(
// //                                 onTap: () => setState(() => selectedAnswers[currentQuestion] = index),
// //                                 child: Container(
// //                                   margin: const EdgeInsets.only(bottom: 8),
// //                                   padding: const EdgeInsets.all(12),
// //                                   decoration: BoxDecoration(
// //                                     color: selected ? Colors.blue.withOpacity(0.05) : Colors.white,
// //                                     borderRadius: BorderRadius.circular(10),
// //                                     border: Border.all(color: selected ? Colors.blue : Colors.grey.shade300, width: selected ? 2 : 1),
// //                                   ),
// //                                   child: Row(
// //                                     children: [
// //                                       CircleAvatar(
// //                                         radius: 16,
// //                                         backgroundColor: selected ? Colors.blue : Colors.grey.shade200,
// //                                         child: Text(['A', 'B', 'C', 'D'][index], style: TextStyle(color: selected ? Colors.white : Colors.black, fontSize: 13)),
// //                                       ),
// //                                       const SizedBox(width: 12),
// //                                       Expanded(child: Text(options[index], style: const TextStyle(fontSize: 15))),
// //                                     ],
// //                                   ),
// //                                 ),
// //                               );
// //                             },
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   // 2. TIGHT SIDEBAR (Right side)
// //                   Container(
// //                     width: 45, // Slightly thinner
// //                     decoration: BoxDecoration(
// //                       color: Colors.grey[50],
// //                       border: Border(left: isUrdu ? BorderSide.none : BorderSide(color: Colors.grey.shade300), right: isUrdu ? BorderSide(color: Colors.grey.shade300) : BorderSide.none),
// //                     ),
// //                     child: ListView.builder(
// //                       padding: const EdgeInsets.symmetric(vertical: 4),
// //                       itemCount: totalQuestions,
// //                       itemBuilder: (_, i) => GestureDetector(
// //                         onTap: () => setState(() => currentQuestion = i),
// //                         child: Container(
// //                           margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 6), // Reduced gap
// //                           height: 30, // Reduced height
// //                           alignment: Alignment.center,
// //                           decoration: BoxDecoration(
// //                             color: i == currentQuestion ? Colors.blue : (selectedAnswers.containsKey(i) ? Colors.black : Colors.green),
// //                             borderRadius: BorderRadius.circular(4),
// //                           ),
// //                           child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             // NAVIGATION BUTTONS
// //             Container(
// //               padding: const EdgeInsets.all(12),
// //               decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.black12))),
// //               child: Row(
// //                 children: [
// //                   Expanded(
// //                     child: OutlinedButton(
// //                       style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(12)),
// //                       onPressed: currentQuestion > 0 ? () => setState(() => currentQuestion--) : null,
// //                       child: Text(isUrdu ? 'پیچھے' : 'Previous'),
// //                     ),
// //                   ),
// //                   const SizedBox(width: 12),
// //                   Expanded(
// //                     child: ElevatedButton(
// //                       style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(12), backgroundColor: Colors.blue, foregroundColor: Colors.white),
// //                       onPressed: currentQuestion < totalQuestions - 1 ? () => setState(() => currentQuestion++) : _submitTest,
// //                       child: Text(isUrdu ? 'اگلا / جمع کریں' : 'Next / Submit'),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             )
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // import 'dart:async';
// // import 'package:flutter/material.dart';

// // class UserTestScreen extends StatefulWidget {
// //   final String categoryId;
// //   final Map<String, dynamic> categoryData;
// //   final Map<String, dynamic> user;
// //   final String language;

// //   const UserTestScreen({
// //     super.key,
// //     required this.categoryId,
// //     required this.categoryData,
// //     required this.user,
// //     required this.language,
// //   });

// //   @override
// //   State<UserTestScreen> createState() => _UserTestScreenState();
// // }

// // class _UserTestScreenState extends State<UserTestScreen> {
// //   int currentQuestion = 0;
// //   Map<int, int> selectedAnswers = {};
// //   int timeLeft = 30 * 60;
// //   Timer? timer;
// //   bool testSubmitted = false;

// //   List get questions => widget.categoryData['questions'] ?? [];
// //   int get totalQuestions => questions.length;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startTimer();
// //   }

// //   void _startTimer() {
// //     timer = Timer.periodic(const Duration(seconds: 1), (t) {
// //       if (timeLeft > 0 && !testSubmitted) {
// //         setState(() => timeLeft--);
// //       } else {
// //         t.cancel();
// //         if (!testSubmitted) _submitTest();
// //       }
// //     });
// //   }

// //   void _submitTest() {
// //     int score = 0;
// //     for (int i = 0; i < totalQuestions; i++) {
// //       if (selectedAnswers[i] == questions[i]['correctAnswer']) {
// //         score++;
// //       }
// //     }
// //     setState(() => testSubmitted = true);

// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (_) => AlertDialog(
// //         title: Text(widget.language == 'english' ? 'Test Submitted' : 'ٹیسٹ مکمل'),
// //         content: Text(
// //           widget.language == 'english'
// //               ? 'Score: $score / $totalQuestions'
// //               : 'اسکور: $score / $totalQuestions',
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {
// //               Navigator.pop(context);
// //               Navigator.pop(context);
// //             },
// //             child: Text(widget.language == 'english' ? 'Dashboard' : 'ڈیش بورڈ'),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   String _formatTime() {
// //     final min = timeLeft ~/ 60;
// //     final sec = timeLeft % 60;
// //     return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
// //   }

// //   double get progress => totalQuestions == 0 ? 0 : selectedAnswers.length / totalQuestions;

// //   @override
// //   void dispose() {
// //     timer?.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final isUrdu = widget.language == 'urdu';
// //     final q = questions[currentQuestion];
// //     final questionText = isUrdu ? q['text'] : (q['englishText'] ?? q['text']);
// //     final options = isUrdu ? q['options'] : (q['englishOptions'] ?? q['options']);

// //     return Directionality(
// //       textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
// //       child: Scaffold(
// //         appBar: AppBar(
// //           elevation: 0,
// //           backgroundColor: Colors.green, // Green Title Bar
// //           foregroundColor: Colors.black, // Black text/icons in Title Bar
// //           title: Text(
// //             isUrdu ? widget.categoryData['urduName'] : widget.categoryData['name'],
// //             style: const TextStyle(color: Colors.black),
// //           ),
// //           actions: [
// //             Padding(
// //               padding: const EdgeInsets.symmetric(horizontal: 16),
// //               child: Center(
// //                 child: Text(
// //                   _formatTime(),
// //                   style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)
// //                 ),
// //               ),
// //             )
// //           ],
// //         ),
// //         body: Column(
// //           children: [
// //             LinearProgressIndicator(
// //               value: progress,
// //               minHeight: 6,
// //               color: Colors.green,
// //               backgroundColor: Colors.green.shade100
// //             ),
// //             Expanded(
// //               child: Row(
// //                 children: [
// //                   // 1. MAIN QUESTION AREA
// //                   Expanded(
// //                     child: Column(
// //                       children: [
// //                         // Question Box
// //                         Container(
// //                           width: double.infinity,
// //                           margin: const EdgeInsets.all(12),
// //                           padding: const EdgeInsets.all(16),
// //                           decoration: BoxDecoration(
// //                             color: Colors.white,
// //                             borderRadius: BorderRadius.circular(12),
// //                             boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
// //                             border: Border.all(color: Colors.grey.shade200),
// //                           ),
// //                           child: Text(
// //                             questionText,
// //                             style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black),
// //                           ),
// //                         ),
// //                         // Options List
// //                         Expanded(
// //                           child: ListView.builder(
// //                             padding: const EdgeInsets.symmetric(horizontal: 12),
// //                             itemCount: options.length,
// //                             physics: const ClampingScrollPhysics(),
// //                             itemBuilder: (_, index) {
// //                               final selected = selectedAnswers[currentQuestion] == index;
// //                               return GestureDetector(
// //                                 onTap: () => setState(() => selectedAnswers[currentQuestion] = index),
// //                                 child: Container(
// //                                   margin: const EdgeInsets.only(bottom: 8),
// //                                   padding: const EdgeInsets.all(12),
// //                                   decoration: BoxDecoration(
// //                                     color: selected ? Colors.green.withOpacity(0.1) : Colors.white,
// //                                     borderRadius: BorderRadius.circular(10),
// //                                     border: Border.all(color: selected ? Colors.green : Colors.grey.shade300, width: selected ? 2 : 1),
// //                                   ),
// //                                   child: Row(
// //                                     children: [
// //                                       CircleAvatar(
// //                                         radius: 16,
// //                                         backgroundColor: selected ? Colors.green : Colors.grey.shade200,
// //                                         child: Text(
// //                                           ['A', 'B', 'C', 'D'][index],
// //                                           style: TextStyle(color: selected ? Colors.white : Colors.black, fontSize: 13)
// //                                         ),
// //                                       ),
// //                                       const SizedBox(width: 12),
// //                                       Expanded(
// //                                         child: Text(
// //                                           options[index],
// //                                           style: const TextStyle(fontSize: 15, color: Colors.black)
// //                                         )
// //                                       ),
// //                                     ],
// //                                   ),
// //                                 ),
// //                               );
// //                             },
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   // 2. TIGHT SIDEBAR (Right side)
// //                   Container(
// //                     width: 45,
// //                     decoration: BoxDecoration(
// //                       color: Colors.grey[50],
// //                       border: Border(
// //                         left: isUrdu ? BorderSide.none : BorderSide(color: Colors.grey.shade300),
// //                         right: isUrdu ? BorderSide(color: Colors.grey.shade300) : BorderSide.none
// //                       ),
// //                     ),
// //                     child: ListView.builder(
// //                       padding: const EdgeInsets.symmetric(vertical: 4),
// //                       itemCount: totalQuestions,
// //                       itemBuilder: (_, i) => GestureDetector(
// //                         onTap: () => setState(() => currentQuestion = i),
// //                         child: Container(
// //                           margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 6),
// //                           height: 30,
// //                           alignment: Alignment.center,
// //                           decoration: BoxDecoration(
// //                             color: i == currentQuestion ? Colors.green : (selectedAnswers.containsKey(i) ? Colors.black : Colors.green.shade300),
// //                             borderRadius: BorderRadius.circular(4),
// //                           ),
// //                           child: Text(
// //                             '${i + 1}',
// //                             style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             // NAVIGATION BUTTONS
// //             Container(
// //               padding: const EdgeInsets.all(12),
// //               decoration: const BoxDecoration(
// //                 color: Colors.white,
// //                 border: Border(top: BorderSide(color: Colors.black12))
// //               ),
// //               child: Row(
// //                 children: [
// //                   Expanded(
// //                     child: SizedBox(
// //                       height: 40, // Smaller height
// //                       child: OutlinedButton(
// //                         style: OutlinedButton.styleFrom(
// //                           padding: EdgeInsets.zero,
// //                           side: const BorderSide(color: Colors.green),
// //                           foregroundColor: Colors.black,
// //                         ),
// //                         onPressed: currentQuestion > 0 ? () => setState(() => currentQuestion--) : null,
// //                         child: Text(isUrdu ? 'پیچھے' : 'Previous'),
// //                       ),
// //                     ),
// //                   ),
// //                   const SizedBox(width: 12),
// //                   Expanded(
// //                     child: SizedBox(
// //                       height: 40, // Smaller height
// //                       child: ElevatedButton(
// //                         style: ElevatedButton.styleFrom(
// //                           padding: EdgeInsets.zero,
// //                           backgroundColor: Colors.green, // Green Button
// //                           foregroundColor: Colors.black, // Black Text
// //                         ),
// //                         onPressed: currentQuestion < totalQuestions - 1 ? () => setState(() => currentQuestion++) : _submitTest,
// //                         child: Text(isUrdu ? 'اگلا / جمع کریں' : 'Next / Submit'),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             )
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// // import 'dart:async';
// // import 'package:flutter/material.dart';

// // class UserTestScreen extends StatefulWidget {
// //   final String categoryId;
// //   final Map<String, dynamic> categoryData;
// //   final Map<String, dynamic> user;
// //   final String language;

// //   const UserTestScreen({
// //     super.key,
// //     required this.categoryId,
// //     required this.categoryData,
// //     required this.user,
// //     required this.language,
// //   });

// //   @override
// //   State<UserTestScreen> createState() => _UserTestScreenState();
// // }

// // class _UserTestScreenState extends State<UserTestScreen> {
// //   int currentQuestion = 0;
// //   Map<int, int> selectedAnswers = {};
// //   int timeLeft = 30 * 60;
// //   Timer? timer;
// //   bool testSubmitted = false;

// //   List get questions => widget.categoryData['questions'] ?? [];
// //   int get totalQuestions => questions.length;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startTimer();
// //   }

// //   void _startTimer() {
// //     timer = Timer.periodic(const Duration(seconds: 1), (t) {
// //       if (timeLeft > 0 && !testSubmitted) {
// //         setState(() => timeLeft--);
// //       } else {
// //         t.cancel();
// //         if (!testSubmitted) _submitTest();
// //       }
// //     });
// //   }

// //   void _submitTest() {
// //     int score = 0;
// //     for (int i = 0; i < totalQuestions; i++) {
// //       if (selectedAnswers[i] == questions[i]['correctAnswer']) {
// //         score++;
// //       }
// //     }
// //     setState(() => testSubmitted = true);

// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (_) => AlertDialog(
// //         title: Text(widget.language == 'english' ? 'Test Submitted' : 'ٹیسٹ مکمل'),
// //         content: Text(
// //           widget.language == 'english'
// //               ? 'Score: $score / $totalQuestions'
// //               : 'اسکور: $score / $totalQuestions',
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {
// //               Navigator.pop(context);
// //               Navigator.pop(context);
// //             },
// //             child: Text(widget.language == 'english' ? 'Dashboard' : 'ڈیش بورڈ'),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   String _formatTime() {
// //     final min = timeLeft ~/ 60;
// //     final sec = timeLeft % 60;
// //     return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
// //   }

// //   double get progress => totalQuestions == 0 ? 0 : selectedAnswers.length / totalQuestions;

// //   @override
// //   void dispose() {
// //     timer?.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final isUrdu = widget.language == 'urdu';
// //     final q = questions[currentQuestion];
// //     final questionText = isUrdu ? q['text'] : (q['englishText'] ?? q['text']);
// //     final options = isUrdu ? q['options'] : (q['englishOptions'] ?? q['options']);

// //     return Directionality(
// //       textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
// //       child: Scaffold(
// //         body: SafeArea(
// //           child: Column(
// //             children: [
// //               // --- NEW TOP BLACK BAR ---
// //               Container(
// //                 width: double.infinity,
// //                 height: 45,
// //                 color: const Color(0xFF2D3E40), // Dark background from image
// //                 padding: const EdgeInsets.symmetric(horizontal: 12),
// //                 child: Row(
// //                   mainAxisAlignment: MainAxisAlignment.end,
// //                   children: [
// //                     GestureDetector(
// //                       onTap: _submitTest,
// //                       child: Container(
// //                         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
// //                         decoration: BoxDecoration(
// //                           color: Colors.teal.shade700,
// //                           borderRadius: BorderRadius.circular(4),
// //                         ),
// //                         child: const Text(
// //                           'سیکشن مکمل کریں',
// //                           style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               // --- APP BAR AS A CONTAINER ---
// //               Container(
// //                 height: 56,
// //                 color: Colors.green,
// //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// //                 child: Row(
// //                   children: [
// //                     const Icon(Icons.arrow_back, color: Colors.black),
// //                     const SizedBox(width: 12),
// //                     Expanded(
// //                       child: Text(
// //                         isUrdu ? widget.categoryData['urduName'] : widget.categoryData['name'],
// //                         style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w500),
// //                       ),
// //                     ),
// //                     Text(
// //                       _formatTime(),
// //                       style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               LinearProgressIndicator(
// //                 value: progress,
// //                 minHeight: 6,
// //                 color: Colors.green,
// //                 backgroundColor: Colors.green.shade100
// //               ),
// //               Expanded(
// //                 child: Row(
// //                   children: [
// //                     // 1. MAIN QUESTION AREA
// //                     Expanded(
// //                       child: Column(
// //                         children: [
// //                           Container(
// //                             width: double.infinity,
// //                             margin: const EdgeInsets.all(12),
// //                             padding: const EdgeInsets.all(16),
// //                             decoration: BoxDecoration(
// //                               color: Colors.white,
// //                               borderRadius: BorderRadius.circular(12),
// //                               boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
// //                               border: Border.all(color: Colors.grey.shade200),
// //                             ),
// //                             child: Text(
// //                               questionText,
// //                               style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black),
// //                             ),
// //                           ),
// //                           Expanded(
// //                             child: ListView.builder(
// //                               padding: const EdgeInsets.symmetric(horizontal: 12),
// //                               itemCount: options.length,
// //                               physics: const ClampingScrollPhysics(),
// //                               itemBuilder: (_, index) {
// //                                 final selected = selectedAnswers[currentQuestion] == index;
// //                                 return GestureDetector(
// //                                   onTap: () => setState(() => selectedAnswers[currentQuestion] = index),
// //                                   child: Container(
// //                                     margin: const EdgeInsets.only(bottom: 8),
// //                                     padding: const EdgeInsets.all(12),
// //                                     decoration: BoxDecoration(
// //                                       color: selected ? Colors.green.withOpacity(0.1) : Colors.white,
// //                                       borderRadius: BorderRadius.circular(10),
// //                                       border: Border.all(color: selected ? Colors.green : Colors.grey.shade300, width: selected ? 2 : 1),
// //                                     ),
// //                                     child: Row(
// //                                       children: [
// //                                         CircleAvatar(
// //                                           radius: 16,
// //                                           backgroundColor: selected ? Colors.green : Colors.grey.shade200,
// //                                           child: Text(
// //                                             ['A', 'B', 'C', 'D'][index],
// //                                             style: TextStyle(color: selected ? Colors.white : Colors.black, fontSize: 13)
// //                                           ),
// //                                         ),
// //                                         const SizedBox(width: 12),
// //                                         Expanded(
// //                                           child: Text(
// //                                             options[index],
// //                                             style: const TextStyle(fontSize: 15, color: Colors.black)
// //                                           )
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   ),
// //                                 );
// //                               },
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                     // 2. SIDEBAR
// //                     Container(
// //                       width: 45,
// //                       decoration: BoxDecoration(
// //                         color: Colors.grey[50],
// //                         border: Border(
// //                           left: isUrdu ? BorderSide.none : BorderSide(color: Colors.grey.shade300),
// //                           right: isUrdu ? BorderSide(color: Colors.grey.shade300) : BorderSide.none
// //                         ),
// //                       ),
// //                       child: ListView.builder(
// //                         padding: const EdgeInsets.symmetric(vertical: 4),
// //                         itemCount: totalQuestions,
// //                         itemBuilder: (_, i) => GestureDetector(
// //                           onTap: () => setState(() => currentQuestion = i),
// //                           child: Container(
// //                             margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 6),
// //                             height: 30,
// //                             alignment: Alignment.center,
// //                             decoration: BoxDecoration(
// //                               color: i == currentQuestion ? Colors.green : (selectedAnswers.containsKey(i) ? Colors.black : Colors.green.shade300),
// //                               borderRadius: BorderRadius.circular(4),
// //                             ),
// //                             child: Text(
// //                               '${i + 1}',
// //                               style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               // NAVIGATION BUTTONS
// //               Container(
// //                 padding: const EdgeInsets.all(12),
// //                 decoration: const BoxDecoration(
// //                   color: Colors.white,
// //                   border: Border(top: BorderSide(color: Colors.black12))
// //                 ),
// //                 child: Row(
// //                   children: [
// //                     Expanded(
// //                       child: SizedBox(
// //                         height: 40,
// //                         child: OutlinedButton(
// //                           style: OutlinedButton.styleFrom(
// //                             padding: EdgeInsets.zero,
// //                             side: const BorderSide(color: Colors.green),
// //                             foregroundColor: Colors.black,
// //                           ),
// //                           onPressed: currentQuestion > 0 ? () => setState(() => currentQuestion--) : null,
// //                           child: Text(isUrdu ? 'پیچھے' : 'Previous'),
// //                         ),
// //                       ),
// //                     ),
// //                     const SizedBox(width: 12),
// //                     Expanded(
// //                       child: SizedBox(
// //                         height: 40,
// //                         child: ElevatedButton(
// //                           style: ElevatedButton.styleFrom(
// //                             padding: EdgeInsets.zero,
// //                             backgroundColor: Colors.green,
// //                             foregroundColor: Colors.black,
// //                           ),
// //                           onPressed: currentQuestion < totalQuestions - 1 ? () => setState(() => currentQuestion++) : _submitTest,
// //                           child: Text(isUrdu ? 'اگلا / جمع کریں' : 'Next / Submit'),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               )
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// // import 'dart:async';
// // import 'package:flutter/material.dart';

// // class UserTestScreen extends StatefulWidget {
// //   final String categoryId;
// //   final Map<String, dynamic> categoryData;
// //   final Map<String, dynamic> user;
// //   final String language;

// //   const UserTestScreen({
// //     super.key,
// //     required this.categoryId,
// //     required this.categoryData,
// //     required this.user,
// //     required this.language,
// //   });

// //   @override
// //   State<UserTestScreen> createState() => _UserTestScreenState();
// // }

// // class _UserTestScreenState extends State<UserTestScreen> {
// //   int currentQuestion = 0;
// //   Map<int, int> selectedAnswers = {};
// //   int timeLeft = 30 * 60;
// //   Timer? timer;
// //   bool testSubmitted = false;

// //   List get questions => widget.categoryData['questions'] ?? [];
// //   int get totalQuestions => questions.length;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startTimer();
// //   }

// //   void _startTimer() {
// //     timer = Timer.periodic(const Duration(seconds: 1), (t) {
// //       if (timeLeft > 0 && !testSubmitted) {
// //         setState(() => timeLeft--);
// //       } else {
// //         t.cancel();
// //         if (!testSubmitted) _submitTest();
// //       }
// //     });
// //   }

// //   void _submitTest() {
// //     int score = 0;
// //     for (int i = 0; i < totalQuestions; i++) {
// //       if (selectedAnswers[i] == questions[i]['correctAnswer']) {
// //         score++;
// //       }
// //     }
// //     setState(() => testSubmitted = true);

// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (_) => AlertDialog(
// //         title: Text(widget.language == 'english' ? 'Test Submitted' : 'ٹیسٹ مکمل'),
// //         content: Text(
// //           widget.language == 'english'
// //               ? 'Score: $score / $totalQuestions'
// //               : 'اسکور: $score / $totalQuestions',
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {
// //               Navigator.pop(context);
// //               Navigator.pop(context);
// //             },
// //             child: Text(widget.language == 'english' ? 'Dashboard' : 'ڈیش بورڈ'),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   String _formatTime() {
// //     final min = timeLeft ~/ 60;
// //     final sec = timeLeft % 60;
// //     return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
// //   }

// //   double get progress => totalQuestions == 0 ? 0 : selectedAnswers.length / totalQuestions;

// //   @override
// //   void dispose() {
// //     timer?.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final isUrdu = widget.language == 'urdu';
// //     final q = questions[currentQuestion];
// //     final questionText = isUrdu ? q['text'] : (q['englishText'] ?? q['text']);
// //     final options = isUrdu ? q['options'] : (q['englishOptions'] ?? q['options']);

// //     return Directionality(
// //       // Keep overall directionality based on language
// //       textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
// //       child: Scaffold(
// //         body: SafeArea(
// //           child: Column(
// //             children: [
// //               // --- UPDATED TOP DARK BAR ---
// //               Container(
// //                 width: double.infinity,
// //                 height: 45,
// //                 color: const Color(0xFF2D3E40),
// //                 padding: const EdgeInsets.symmetric(horizontal: 12),
// //                 child: Stack( // Using stack to ensure the timer stays perfectly centered
// //                   alignment: Alignment.center,
// //                   children: [
// //                     // 1. Section Complete Button (Left Aligned)
// //                     Positioned(
// //                       left: 0,
// //                       child: GestureDetector(
// //                         onTap: _submitTest,
// //                         child: Container(
// //                           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// //                           decoration: BoxDecoration(
// //                             color: const Color(0xFF235D5E), // Teal color from image
// //                             borderRadius: BorderRadius.circular(4),
// //                           ),
// //                           child: const Text(
// //                             'سیکشن مکمل کریں',
// //                             style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                     // 2. Timer (Center Aligned)
// //                     Row(
// //                       mainAxisSize: MainAxisSize.min,
// //                       children: [
// //                         const Icon(Icons.access_time, color: Colors.white, size: 18),
// //                         const SizedBox(width: 8),
// //                         Text(
// //                           _formatTime(),
// //                           style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
// //                         ),
// //                         const SizedBox(width: 8),
// //                         const Text(
// //                           'سیکشن کا بقیہ وقت:',
// //                           style: TextStyle(color: Colors.white, fontSize: 12),
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               // --- GREEN APP BAR ---
// //               Container(
// //                 height: 56,
// //                 color: Colors.green,
// //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// //                 child: Row(
// //                   children: [
// //                     const Icon(Icons.arrow_back, color: Colors.black),
// //                     const SizedBox(width: 12),
// //                     Expanded(
// //                       child: Text(
// //                         isUrdu ? widget.categoryData['urduName'] : widget.categoryData['name'],
// //                         style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w500),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               LinearProgressIndicator(
// //                 value: progress,
// //                 minHeight: 6,
// //                 color: Colors.green,
// //                 backgroundColor: Colors.green.shade100
// //               ),
// //               Expanded(
// //                 child: Row(
// //                   children: [
// //                     // MAIN QUESTION AREA
// //                     Expanded(
// //                       child: Column(
// //                         children: [
// //                           Container(
// //                             width: double.infinity,
// //                             margin: const EdgeInsets.all(12),
// //                             padding: const EdgeInsets.all(16),
// //                             decoration: BoxDecoration(
// //                               color: Colors.white,
// //                               borderRadius: BorderRadius.circular(12),
// //                               boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
// //                               border: Border.all(color: Colors.grey.shade200),
// //                             ),
// //                             child: Text(
// //                               questionText,
// //                               style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black),
// //                             ),
// //                           ),
// //                           Expanded(
// //                             child: ListView.builder(
// //                               padding: const EdgeInsets.symmetric(horizontal: 12),
// //                               itemCount: options.length,
// //                               physics: const ClampingScrollPhysics(),
// //                               itemBuilder: (_, index) {
// //                                 final selected = selectedAnswers[currentQuestion] == index;
// //                                 return GestureDetector(
// //                                   onTap: () => setState(() => selectedAnswers[currentQuestion] = index),
// //                                   child: Container(
// //                                     margin: const EdgeInsets.only(bottom: 8),
// //                                     padding: const EdgeInsets.all(12),
// //                                     decoration: BoxDecoration(
// //                                       color: selected ? Colors.green.withOpacity(0.1) : Colors.white,
// //                                       borderRadius: BorderRadius.circular(10),
// //                                       border: Border.all(color: selected ? Colors.green : Colors.grey.shade300, width: selected ? 2 : 1),
// //                                     ),
// //                                     child: Row(
// //                                       children: [
// //                                         CircleAvatar(
// //                                           radius: 16,
// //                                           backgroundColor: selected ? Colors.green : Colors.grey.shade200,
// //                                           child: Text(
// //                                             ['A', 'B', 'C', 'D'][index],
// //                                             style: TextStyle(color: selected ? Colors.white : Colors.black, fontSize: 13)
// //                                           ),
// //                                         ),
// //                                         const SizedBox(width: 12),
// //                                         Expanded(
// //                                           child: Text(
// //                                             options[index],
// //                                             style: const TextStyle(fontSize: 15, color: Colors.black)
// //                                           )
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   ),
// //                                 );
// //                               },
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                     // SIDEBAR
// //                     Container(
// //                       width: 45,
// //                       decoration: BoxDecoration(
// //                         color: Colors.grey[50],
// //                         border: Border(
// //                           left: isUrdu ? BorderSide.none : BorderSide(color: Colors.grey.shade300),
// //                           right: isUrdu ? BorderSide(color: Colors.grey.shade300) : BorderSide.none
// //                         ),
// //                       ),
// //                       child: ListView.builder(
// //                         padding: const EdgeInsets.symmetric(vertical: 4),
// //                         itemCount: totalQuestions,
// //                         itemBuilder: (_, i) => GestureDetector(
// //                           onTap: () => setState(() => currentQuestion = i),
// //                           child: Container(
// //                             margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 6),
// //                             height: 30,
// //                             alignment: Alignment.center,
// //                             decoration: BoxDecoration(
// //                               color: i == currentQuestion ? Colors.green : (selectedAnswers.containsKey(i) ? Colors.black : Colors.green.shade300),
// //                               borderRadius: BorderRadius.circular(4),
// //                             ),
// //                             child: Text(
// //                               '${i + 1}',
// //                               style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               // NAVIGATION BUTTONS
// //               Container(
// //                 padding: const EdgeInsets.all(12),
// //                 decoration: const BoxDecoration(
// //                   color: Colors.white,
// //                   border: Border(top: BorderSide(color: Colors.black12))
// //                 ),
// //                 child: Row(
// //                   children: [
// //                     Expanded(
// //                       child: SizedBox(
// //                         height: 40,
// //                         child: OutlinedButton(
// //                           style: OutlinedButton.styleFrom(
// //                             padding: EdgeInsets.zero,
// //                             side: const BorderSide(color: Colors.green),
// //                             foregroundColor: Colors.black,
// //                           ),
// //                           onPressed: currentQuestion > 0 ? () => setState(() => currentQuestion--) : null,
// //                           child: Text(isUrdu ? 'پیچھے' : 'Previous'),
// //                         ),
// //                       ),
// //                     ),
// //                     const SizedBox(width: 12),
// //                     Expanded(
// //                       child: SizedBox(
// //                         height: 40,
// //                         child: ElevatedButton(
// //                           style: ElevatedButton.styleFrom(
// //                             padding: EdgeInsets.zero,
// //                             backgroundColor: Colors.green,
// //                             foregroundColor: Colors.black,
// //                           ),
// //                           onPressed: currentQuestion < totalQuestions - 1 ? () => setState(() => currentQuestion++) : _submitTest,
// //                           child: Text(isUrdu ? 'اگلا / جمع کریں' : 'Next / Submit'),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               )
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // import 'dart:async';
// // import 'package:flutter/material.dart';

// // class UserTestScreen extends StatefulWidget {
// //   final String categoryId;
// //   final Map<String, dynamic> categoryData;
// //   final Map<String, dynamic> user;
// //   final String language;

// //   const UserTestScreen({
// //     super.key,
// //     required this.categoryId,
// //     required this.categoryData,
// //     required this.user,
// //     required this.language,
// //   });

// //   @override
// //   State<UserTestScreen> createState() => _UserTestScreenState();
// // }

// // class _UserTestScreenState extends State<UserTestScreen> {
// //   int currentQuestion = 0;
// //   Map<int, int> selectedAnswers = {};
// //   int timeLeft = 30 * 60; // 30 منٹ
// //   Timer? timer;
// //   bool testSubmitted = false;

// //   List get questions => widget.categoryData['questions'] ?? [];
// //   int get totalQuestions => questions.length;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startTimer();
// //   }

// //   void _startTimer() {
// //     timer = Timer.periodic(const Duration(seconds: 1), (t) {
// //       if (timeLeft > 0 && !testSubmitted) {
// //         setState(() => timeLeft--);
// //       } else {
// //         t.cancel();
// //         if (!testSubmitted) _submitTest();
// //       }
// //     });
// //   }

// //   void _submitTest() {
// //     int score = 0;
// //     for (int i = 0; i < totalQuestions; i++) {
// //       if (selectedAnswers[i] == questions[i]['correctAnswer']) {
// //         score++;
// //       }
// //     }
// //     setState(() => testSubmitted = true);

// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (_) => AlertDialog(
// //         title: Text(widget.language == 'english' ? 'Test Submitted' : 'ٹیسٹ مکمل'),
// //         content: Text(
// //           widget.language == 'english'
// //               ? 'Score: $score / $totalQuestions'
// //               : 'اسکور: $score / $totalQuestions',
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {
// //               Navigator.pop(context);
// //               Navigator.pop(context);
// //             },
// //             child: Text(widget.language == 'english' ? 'Dashboard' : 'ڈیش بورڈ'),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   String _formatTime() {
// //     final min = timeLeft ~/ 60;
// //     final sec = timeLeft % 60;
// //     return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
// //   }

// //   double get progress => totalQuestions == 0 ? 0 : selectedAnswers.length / totalQuestions;

// //   @override
// //   void dispose() {
// //     timer?.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final isUrdu = widget.language == 'urdu';
// //     final q = questions[currentQuestion];
// //     final questionText = isUrdu ? q['text'] : (q['englishText'] ?? q['text']);
// //     final options = isUrdu ? q['options'] : (q['englishOptions'] ?? q['options']);

// //     return Directionality(
// //       textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
// //       child: Scaffold(
// //         body: SafeArea(
// //           child: Column(
// //             children: [
// //               // --- UPDATED TOP BAR (Based on image_24ba6a.png) ---
// //               Container(
// //                 width: double.infinity,
// //                 height: 60, // تھوڑی سی اونچائی بڑھائی گئی ہے تاکہ ٹائم نیچے آ سکے
// //                 color: const Color(0xFF2D3E40),
// //                 padding: const EdgeInsets.symmetric(horizontal: 12),
// //                 child: Stack(
// //                   alignment: Alignment.center,
// //                   children: [
// //                     // 1. دائیں طرف: سوال اور سیکشن کی معلومات
// //                     Positioned(
// //                       left: 0,
// //                       child: Column(
// //                         mainAxisAlignment: MainAxisAlignment.center,
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Text(
// //                             'سوال: ${currentQuestion + 1}',
// //                             style: const TextStyle(color: Colors.white, fontSize: 12),
// //                           ),
// //                           const Text(
// //                             'سیکشن: 1',
// //                             style: TextStyle(color: Colors.white, fontSize: 12),
// //                           ),
// //                         ],
// //                       ),
// //                     ),

// //                     // 2. درمیان میں: لیبل اوپر اور ٹائم نیچے
// //                     Column(
// //                       mainAxisAlignment: MainAxisAlignment.center,
// //                       children: [
// //                         const Text(
// //                           'سیکشن کا بقیہ وقت:',
// //                           style: TextStyle(color: Colors.white, fontSize: 12),
// //                         ),
// //                         const SizedBox(height: 2),
// //                         Text(
// //                           _formatTime(),
// //                           style: const TextStyle(
// //                             color: Colors.white,
// //                             fontSize: 18,
// //                             fontWeight: FontWeight.bold,
// //                             letterSpacing: 1.2,
// //                           ),
// //                         ),
// //                       ],
// //                     ),

// //                     // 3. بائیں طرف: "سیکشن مکمل کریں" بٹن
// //                     Positioned(
// //                       right: 0,
// //                       child: GestureDetector(
// //                         onTap: _submitTest,
// //                         child: Container(
// //                           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// //                           decoration: BoxDecoration(
// //                             color: const Color(0xFF1E8E8E),
// //                             borderRadius: BorderRadius.circular(4),
// //                           ),
// //                           child: const Text(
// //                             'سیکشن مکمل کریں',
// //                             style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               // --- باقی اسکرین کا حصہ ---
// //               Container(
// //                 height: 50,
// //                 color: const Color(0xFF4CAF50), // سبز رنگ کا ایپ بار
// //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// //                 child: Row(
// //                   children: [
// //                     Expanded(
// //                       child: Text(
// //                         isUrdu ? widget.categoryData['urduName'] : widget.categoryData['name'],
// //                         style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
// //                       ),
// //                     ),
// //                     const Icon(Icons.arrow_forward, color: Colors.black),
// //                   ],
// //                 ),
// //               ),
// //               LinearProgressIndicator(
// //                 value: progress,
// //                 minHeight: 6,
// //                 color: Colors.green,
// //                 backgroundColor: Colors.green.shade100,
// //               ),
// //               Expanded(
// //                 child: Row(
// //                   children: [
// //                     // سوالات کا ایریا
// //                     Expanded(
// //                       child: Column(
// //                         children: [
// //                           Container(
// //                             width: double.infinity,
// //                             margin: const EdgeInsets.all(12),
// //                             padding: const EdgeInsets.all(16),
// //                             decoration: BoxDecoration(
// //                               color: Colors.white,
// //                               borderRadius: BorderRadius.circular(12),
// //                               boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
// //                               border: Border.all(color: Colors.grey.shade200),
// //                             ),
// //                             child: Text(
// //                               questionText,
// //                               style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black),
// //                             ),
// //                           ),
// //                           Expanded(
// //                             child: ListView.builder(
// //                               padding: const EdgeInsets.symmetric(horizontal: 12),
// //                               itemCount: options.length,
// //                               itemBuilder: (_, index) {
// //                                 final selected = selectedAnswers[currentQuestion] == index;
// //                                 return GestureDetector(
// //                                   onTap: () => setState(() => selectedAnswers[currentQuestion] = index),
// //                                   child: Container(
// //                                     margin: const EdgeInsets.only(bottom: 10),
// //                                     padding: const EdgeInsets.all(12),
// //                                     decoration: BoxDecoration(
// //                                       color: selected ? Colors.green.withOpacity(0.1) : Colors.white,
// //                                       borderRadius: BorderRadius.circular(10),
// //                                       border: Border.all(color: selected ? Colors.green : Colors.grey.shade300, width: selected ? 2 : 1),
// //                                     ),
// //                                     child: Row(
// //                                       children: [
// //                                         Expanded(
// //                                           child: Text(
// //                                             options[index],
// //                                             style: const TextStyle(fontSize: 15, color: Colors.black),
// //                                           ),
// //                                         ),
// //                                         const SizedBox(width: 10),
// //                                         CircleAvatar(
// //                                           radius: 16,
// //                                           backgroundColor: selected ? Colors.green : Colors.grey.shade200,
// //                                           child: Text(
// //                                             ['A', 'B', 'C', 'D'][index],
// //                                             style: TextStyle(color: selected ? Colors.white : Colors.black, fontSize: 13),
// //                                           ),
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   ),
// //                                 );
// //                               },
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                     // سائیڈ بار (سوالات کے نمبر)
// //                     Container(
// //                       width: 45,
// //                       decoration: BoxDecoration(
// //                         color: Colors.grey[50],
// //                         border: Border(right: isUrdu ? BorderSide(color: Colors.grey.shade300) : BorderSide.none),
// //                       ),
// //                       child: ListView.builder(
// //                         itemCount: totalQuestions,
// //                         itemBuilder: (_, i) => GestureDetector(
// //                           onTap: () => setState(() => currentQuestion = i),
// //                           child: Container(
// //                             margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
// //                             height: 30,
// //                             alignment: Alignment.center,
// //                             decoration: BoxDecoration(
// //                               color: i == currentQuestion ? Colors.green : (selectedAnswers.containsKey(i) ? Colors.black : Colors.green.shade300),
// //                               borderRadius: BorderRadius.circular(4),
// //                             ),
// //                             child: Text(
// //                               '${i + 1}',
// //                               style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               // نیچے کے بٹن
// //               Container(
// //                 padding: const EdgeInsets.all(12),
// //                 color: Colors.white,
// //                 child: Row(
// //                   children: [
// //                     Expanded(
// //                       child: ElevatedButton(
// //                         style: ElevatedButton.styleFrom(
// //                           backgroundColor: const Color(0xFF4CAF50),
// //                           foregroundColor: Colors.white,
// //                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// //                         ),
// //                         onPressed: currentQuestion < totalQuestions - 1 ? () => setState(() => currentQuestion++) : _submitTest,
// //                         child: Text(isUrdu ? 'اگلا / جمع کریں' : 'Next / Submit'),
// //                       ),
// //                     ),
// //                     const SizedBox(width: 12),
// //                     Expanded(
// //                       child: OutlinedButton(
// //                         style: OutlinedButton.styleFrom(
// //                           side: const BorderSide(color: Colors.grey),
// //                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// //                         ),
// //                         onPressed: currentQuestion > 0 ? () => setState(() => currentQuestion--) : null,
// //                         child: Text(isUrdu ? 'پیچھے' : 'Previous', style: const TextStyle(color: Colors.grey)),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               )
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // // }
// // import 'dart:async';
// // import 'package:flutter/material.dart';

// // class UserTestScreen extends StatefulWidget {
// //   final String categoryId;
// //   final Map<String, dynamic> categoryData;
// //   final Map<String, dynamic> user;
// //   final String language;

// //   const UserTestScreen({
// //     super.key,
// //     required this.categoryId,
// //     required this.categoryData,
// //     required this.user,
// //     required this.language,
// //   });

// //   @override
// //   State<UserTestScreen> createState() => _UserTestScreenState();
// // }

// // class _UserTestScreenState extends State<UserTestScreen> {
// //   int currentQuestion = 0;
// //   Map<int, int> selectedAnswers = {};
// //   int timeLeft = 30 * 60; // 30 منٹ
// //   Timer? timer;
// //   bool testSubmitted = false;

// //   List get questions => widget.categoryData['questions'] ?? [];
// //   int get totalQuestions => questions.length;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startTimer();
// //   }

// //   void _startTimer() {
// //     timer = Timer.periodic(const Duration(seconds: 1), (t) {
// //       if (timeLeft > 0 && !testSubmitted) {
// //         setState(() => timeLeft--);
// //       } else {
// //         t.cancel();
// //         if (!testSubmitted) _submitTest();
// //       }
// //     });
// //   }

// //   void _submitTest() {
// //     int score = 0;
// //     for (int i = 0; i < totalQuestions; i++) {
// //       if (selectedAnswers[i] == questions[i]['correctAnswer']) {
// //         score++;
// //       }
// //     }
// //     setState(() => testSubmitted = true);

// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (_) => AlertDialog(
// //         title: Text(widget.language == 'english' ? 'Test Submitted' : 'ٹیسٹ مکمل'),
// //         content: Text(
// //           widget.language == 'english'
// //               ? 'Score: $score / $totalQuestions'
// //               : 'اسکور: $score / $totalQuestions',
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {
// //               Navigator.pop(context);
// //               Navigator.pop(context);
// //             },
// //             child: Text(widget.language == 'english' ? 'Dashboard' : 'ڈیش بورڈ'),
// //           )
// //         ],
// //       ),
// //     );
// //   }

// //   String _formatTime() {
// //     final min = timeLeft ~/ 60;
// //     final sec = timeLeft % 60;
// //     return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
// //   }

// //   double get progress => totalQuestions == 0 ? 0 : selectedAnswers.length / totalQuestions;

// //   @override
// //   void dispose() {
// //     timer?.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final isUrdu = widget.language == 'urdu';
// //     final q = questions[currentQuestion];
// //     final questionText = isUrdu ? q['text'] : (q['englishText'] ?? q['text']);
// //     final options = isUrdu ? q['options'] : (q['englishOptions'] ?? q['options']);

// //     return Directionality(
// //       textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
// //       child: Scaffold(
// //         body: SafeArea(
// //           child: Column(
// //             children: [
// //               // --- TOP BAR (Timer Section) ---
// //               Container(
// //                 width: double.infinity,
// //                 height: 60,
// //                 color: const Color(0xFF2D3E40),
// //                 padding: const EdgeInsets.symmetric(horizontal: 12),
// //                 child: Stack(
// //                   alignment: Alignment.center,
// //                   children: [
// //                     Positioned(
// //                       left: 0,
// //                       child: Column(
// //                         mainAxisAlignment: MainAxisAlignment.center,
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Text(
// //                             'سوال: ${currentQuestion + 1}',
// //                             style: const TextStyle(color: Colors.white, fontSize: 12),
// //                           ),
// //                           const Text(
// //                             'سیکشن: 1',
// //                             style: TextStyle(color: Colors.white, fontSize: 12),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                     Column(
// //                       mainAxisAlignment: MainAxisAlignment.center,
// //                       children: [
// //                         const Text(
// //                           'سیکشن کا بقیہ وقت:',
// //                           style: TextStyle(color: Colors.white, fontSize: 12),
// //                         ),
// //                         const SizedBox(height: 2),
// //                         Text(
// //                           _formatTime(),
// //                           style: const TextStyle(
// //                             color: Colors.white,
// //                             fontSize: 18,
// //                             fontWeight: FontWeight.bold,
// //                             letterSpacing: 1.2,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                     Positioned(
// //                       right: 0,
// //                       child: GestureDetector(
// //                         onTap: _submitTest,
// //                         child: Container(
// //                           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// //                           decoration: BoxDecoration(
// //                             color: const Color(0xFF1E8E8E),
// //                             borderRadius: BorderRadius.circular(4),
// //                           ),
// //                           child: const Text(
// //                             'سیکشن مکمل کریں',
// //                             style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               // --- FIXED GREEN BAR (User & Test Info) ---
// //               Container(
// //                 height: 50,
// //                 color: const Color(0xFF4CAF50),
// //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// //                 child: Row(
// //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                   children: [
// //                     // بائیں طرف: ٹیسٹ کی معلومات
// //                     Row(
// //                       children: [
// //                         const Text(
// //                           'اردو ٹیسٹ: ',
// //                           style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
// //                         ),
// //                         Text(
// //                           isUrdu ? widget.categoryData['urduName'] : widget.categoryData['name'],
// //                           style: const TextStyle(color: Colors.black, fontSize: 16),
// //                         ),
// //                       ],
// //                     ),
// //                     // دائیں طرف: امیدوار کا نام
// //                     Row(
// //                       children: [
// //                         const Text(
// //                           'امیدوار: ',
// //                           style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
// //                         ),
// //                         Text(
// //                           '${widget.user['name']}',
// //                           style: const TextStyle(color: Colors.black, fontSize: 16),
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               LinearProgressIndicator(
// //                 value: progress,
// //                 minHeight: 6,
// //                 color: Colors.green,
// //                 backgroundColor: Colors.green.shade100,
// //               ),
// //               Expanded(
// //                 child: Row(
// //                   children: [
// //                     Expanded(
// //                       child: Column(
// //                         children: [
// //                           Container(
// //                             width: double.infinity,
// //                             margin: const EdgeInsets.all(12),
// //                             padding: const EdgeInsets.all(16),
// //                             decoration: BoxDecoration(
// //                               color: Colors.white,
// //                               borderRadius: BorderRadius.circular(12),
// //                               boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
// //                               border: Border.all(color: Colors.grey.shade200),
// //                             ),
// //                             child: Text(
// //                               questionText,
// //                               style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black),
// //                             ),
// //                           ),
// //                           Expanded(
// //                             child: ListView.builder(
// //                               padding: const EdgeInsets.symmetric(horizontal: 12),
// //                               itemCount: options.length,
// //                               itemBuilder: (_, index) {
// //                                 final selected = selectedAnswers[currentQuestion] == index;
// //                                 return GestureDetector(
// //                                   onTap: () => setState(() => selectedAnswers[currentQuestion] = index),
// //                                   child: Container(
// //                                     margin: const EdgeInsets.only(bottom: 10),
// //                                     padding: const EdgeInsets.all(12),
// //                                     decoration: BoxDecoration(
// //                                       color: selected ? Colors.green.withOpacity(0.1) : Colors.white,
// //                                       borderRadius: BorderRadius.circular(10),
// //                                       border: Border.all(color: selected ? Colors.green : Colors.grey.shade300, width: selected ? 2 : 1),
// //                                     ),
// //                                     child: Row(
// //                                       children: [
// //                                         Expanded(
// //                                           child: Text(
// //                                             options[index],
// //                                             style: const TextStyle(fontSize: 15, color: Colors.black),
// //                                           ),
// //                                         ),
// //                                         const SizedBox(width: 10),
// //                                         CircleAvatar(
// //                                           radius: 16,
// //                                           backgroundColor: selected ? Colors.green : Colors.grey.shade200,
// //                                           child: Text(
// //                                             ['A', 'B', 'C', 'D'][index],
// //                                             style: TextStyle(color: selected ? Colors.white : Colors.black, fontSize: 13),
// //                                           ),
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   ),
// //                                 );
// //                               },
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                     Container(
// //                       width: 45,
// //                       decoration: BoxDecoration(
// //                         color: Colors.grey[50],
// //                         border: Border(right: isUrdu ? BorderSide(color: Colors.grey.shade300) : BorderSide.none),
// //                       ),
// //                       child: ListView.builder(
// //                         itemCount: totalQuestions,
// //                         itemBuilder: (_, i) => GestureDetector(
// //                           onTap: () => setState(() => currentQuestion = i),
// //                           child: Container(
// //                             margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
// //                             height: 30,
// //                             alignment: Alignment.center,
// //                             decoration: BoxDecoration(
// //                               color: i == currentQuestion ? Colors.green : (selectedAnswers.containsKey(i) ? Colors.black : Colors.green.shade300),
// //                               borderRadius: BorderRadius.circular(4),
// //                             ),
// //                             child: Text(
// //                               '${i + 1}',
// //                               style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               Container(
// //                 padding: const EdgeInsets.all(12),
// //                 color: Colors.white,
// //                 child: Row(
// //                   children: [
// //                     Expanded(
// //                       child: ElevatedButton(
// //                         style: ElevatedButton.styleFrom(
// //                           backgroundColor: primaryGreen,
// //                           foregroundColor: Colors.white,
// //                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// //                         ),
// //                         onPressed: currentQuestion < totalQuestions - 1 ? () => setState(() => currentQuestion++) : _submitTest,
// //                         child: Text(isUrdu ? 'اگلا / جمع کریں' : 'Next / Submit'),
// //                       ),
// //                     ),
// //                     const SizedBox(width: 12),
// //                     Expanded(
// //                       child: OutlinedButton(
// //                         style: OutlinedButton.styleFrom(
// //                           side: const BorderSide(color: Colors.grey),
// //                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// //                         ),
// //                         onPressed: currentQuestion > 0 ? () => setState(() => currentQuestion--) : null,
// //                         child: Text(isUrdu ? 'پیچھے' : 'Previous', style: const TextStyle(color: Colors.grey)),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               )
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // import 'dart:async';
// // import 'package:flutter/material.dart';

// // class UserTestScreen extends StatefulWidget {
// //   final String categoryId;
// //   final Map<String, dynamic> categoryData;
// //   final Map<String, dynamic> user;
// //   final String language;

// //   const UserTestScreen({
// //     super.key,
// //     required this.categoryId,
// //     required this.categoryData,
// //     required this.user,
// //     required this.language,
// //   });

// //   @override
// //   State<UserTestScreen> createState() => _UserTestScreenState();
// // }

// // class _UserTestScreenState extends State<UserTestScreen> {
// //   int currentQuestion = 0;
// //   Map<int, int> selectedAnswers = {};
// //   int timeLeft = 30 * 60; // 30 Minutes
// //   Timer? timer;
// //   bool testSubmitted = false;

// //   final Color primaryGreen = const Color(0xFF075C4B);

// //   List get questions => widget.categoryData['questions'] ?? [];
// //   int get totalQuestions => questions.length;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startTimer();
// //   }

// //   void _startTimer() {
// //     timer = Timer.periodic(const Duration(seconds: 1), (t) {
// //       if (timeLeft > 0 && !testSubmitted) {
// //         setState(() => timeLeft--);
// //       } else {
// //         t.cancel();
// //         if (!testSubmitted) _goToDashboard();
// //       }
// //     });
// //   }

// //   void _goToDashboard() {
// //     if (testSubmitted) return;
// //     setState(() => testSubmitted = true);
// //     timer?.cancel();

// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (context) => Directionality(
// //         textDirection: TextDirection.rtl,
// //         child: AlertDialog(
// //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
// //           content: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: const [
// //               Icon(Icons.check_circle, color: Color(0xFF075C4B), size: 60),
// //               SizedBox(height: 20),
// //               Text(
// //                 'شکریہ!',
// //                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
// //               ),
// //               SizedBox(height: 10),
// //               Text(
// //                 'آپ کو آپ کے نتائج کے بارے میں آگاہ کر دیا جائے گا۔',
// //                 textAlign: TextAlign.center,
// //                 style: TextStyle(fontSize: 16),
// //               ),
// //             ],
// //           ),
// //           actions: [
// //             Center(
// //               child: ElevatedButton(
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: const Color(0xFF075C4B),
// //                   padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
// //                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
// //                 ),
// //                 onPressed: () {
// //                   Navigator.pop(context); // Close dialog
// //                   Navigator.pop(context); // Return to Dashboard
// //                 },
// //                 child: const Text(
// //                   'ڈیش بورڈ پر واپس جائیں',
// //                   style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(height: 10),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   String _formatTime() {
// //     final min = timeLeft ~/ 60;
// //     final sec = timeLeft % 60;
// //     return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
// //   }

// //   double get progress =>
// //       totalQuestions == 0 ? 0 : selectedAnswers.length / totalQuestions;

// //   @override
// //   void dispose() {
// //     timer?.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final isUrdu = widget.language == 'urdu';
// //     final q = questions[currentQuestion];
// //     final questionText = isUrdu ? q['text'] : (q['englishText'] ?? q['text']);
// //     final options = isUrdu
// //         ? q['options']
// //         : (q['englishOptions'] ?? q['options']);

// //     return Directionality(
// //       textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
// //       child: Scaffold(
// //         body: SafeArea(
// //           child: Column(
// //             children: [
// //               // --- TOP BAR ---
// //               Container(
// //                 width: double.infinity,
// //                 height: 60,
// //                 color: const Color(0xFF2D3E40),
// //                 padding: const EdgeInsets.symmetric(horizontal: 10),
// //                 child: Stack(
// //                   alignment: Alignment.center,
// //                   children: [
// //                     Positioned(
// //                       left: 0,
// //                       child: Column(
// //                         mainAxisAlignment: MainAxisAlignment.center,
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Text(
// //                             'سوال: ${currentQuestion + 1}',
// //                             style: const TextStyle(color: Colors.white, fontSize: 11),
// //                           ),
// //                           const Text(
// //                             'سیکشن: 1',
// //                             style: TextStyle(color: Colors.white, fontSize: 11),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                     Column(
// //                       mainAxisAlignment: MainAxisAlignment.center,
// //                       children: [
// //                         const Text(
// //                           'سیکشن کا بقیہ وقت:',
// //                           style: TextStyle(color: Colors.white, fontSize: 10),
// //                         ),
// //                         Text(
// //                           _formatTime(),
// //                           style: const TextStyle(
// //                             color: Colors.white,
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                     Positioned(
// //                       right: 0,
// //                       child: Column(
// //                         mainAxisAlignment: MainAxisAlignment.center,
// //                         children: [
// //                           GestureDetector(
// //                             onTap: _goToDashboard,
// //                             child: Container(
// //                               padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
// //                               decoration: BoxDecoration(
// //                                 color: const Color(0xFF1E8E8E), // Kept original color
// //                                 borderRadius: BorderRadius.circular(4),
// //                               ),
// //                               constraints: const BoxConstraints(maxWidth: 85),
// //                               child: const Text(
// //                                 'سیکشن مکمل کریں',
// //                                 textAlign: TextAlign.center,
// //                                 style: TextStyle(
// //                                   color: Colors.white,
// //                                   fontSize: 8.5,
// //                                   fontWeight: FontWeight.bold,
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                           const SizedBox(height: 4),
// //                           Container(
// //                             width: 60, // Smaller length
// //                             padding: const EdgeInsets.symmetric(vertical: 2),
// //                             decoration: BoxDecoration(
// //                               color: Colors.grey.shade400, // Changed to grey
// //                               borderRadius: BorderRadius.circular(4),
// //                             ),
// //                             child: Text(
// //                               '${(progress * 100).toInt()}%',
// //                               textAlign: TextAlign.center,
// //                               style: const TextStyle(
// //                                 color: Colors.black,
// //                                 fontSize: 9,
// //                                 fontWeight: FontWeight.bold,
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               // --- FIXED GREEN BAR ---
// //               Container(
// //                 height: 50,
// //                 color: primaryGreen,
// //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// //                 child: Row(
// //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                   children: [
// //                     Row(
// //                       children: [
// //                         const Text(
// //                           'امیدوار: ',
// //                           style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
// //                         ),
// //                         Text(
// //                           '${widget.user['name']}',
// //                           style: const TextStyle(color: Colors.white, fontSize: 14),
// //                         ),
// //                       ],
// //                     ),
// //                     Row(
// //                       children: [
// //                         const Text(
// //                           'اردو ٹیسٹ: ',
// //                           style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
// //                         ),
// //                         Text(
// //                           isUrdu ? widget.categoryData['urduName'] : widget.categoryData['name'],
// //                           style: const TextStyle(color: Colors.white, fontSize: 14),
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),

// //               Expanded(
// //                 child: Row(
// //                   children: [
// //                     Expanded(
// //                       child: Column(
// //                         children: [
// //                           Container(
// //                             width: double.infinity,
// //                             margin: const EdgeInsets.all(12),
// //                             padding: const EdgeInsets.all(16),
// //                             decoration: BoxDecoration(
// //                               color: Colors.white,
// //                               borderRadius: BorderRadius.circular(12),
// //                               boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
// //                               border: Border.all(color: Colors.grey.shade200),
// //                             ),
// //                             child: Text(
// //                               questionText,
// //                               style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
// //                             ),
// //                           ),
// //                           Expanded(
// //                             child: ListView.builder(
// //                               padding: const EdgeInsets.symmetric(horizontal: 12),
// //                               itemCount: options.length,
// //                               itemBuilder: (_, index) {
// //                                 final selected = selectedAnswers[currentQuestion] == index;
// //                                 return GestureDetector(
// //                                   onTap: () => setState(() => selectedAnswers[currentQuestion] = index),
// //                                   child: Container(
// //                                     margin: const EdgeInsets.only(bottom: 10),
// //                                     padding: const EdgeInsets.all(12),
// //                                     decoration: BoxDecoration(
// //                                       color: selected ? primaryGreen.withOpacity(0.1) : Colors.white,
// //                                       borderRadius: BorderRadius.circular(10),
// //                                       border: Border.all(
// //                                         color: selected ? primaryGreen : Colors.grey.shade300,
// //                                         width: selected ? 2 : 1,
// //                                       ),
// //                                     ),
// //                                     child: Row(
// //                                       children: [
// //                                         Expanded(
// //                                           child: Text(
// //                                             options[index],
// //                                             style: const TextStyle(fontSize: 15),
// //                                           ),
// //                                         ),
// //                                         const SizedBox(width: 10),
// //                                         CircleAvatar(
// //                                           radius: 16,
// //                                           backgroundColor: selected ? primaryGreen : Colors.grey.shade200,
// //                                           child: Text(
// //                                             ['A', 'B', 'C', 'D'][index],
// //                                             style: TextStyle(color: selected ? Colors.white : Colors.black, fontSize: 13),
// //                                           ),
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   ),
// //                                 );
// //                               },
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                     Container(
// //                       width: 45,
// //                       decoration: BoxDecoration(
// //                         color: Colors.grey[50],
// //                         border: Border(right: isUrdu ? BorderSide(color: Colors.grey.shade300) : BorderSide.none),
// //                       ),
// //                       child: ListView.builder(
// //                         itemCount: totalQuestions,
// //                         itemBuilder: (_, i) => GestureDetector(
// //                           onTap: () => setState(() => currentQuestion = i),
// //                           child: Container(
// //                             margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
// //                             height: 30,
// //                             alignment: Alignment.center,
// //                             decoration: BoxDecoration(
// //                               color: i == currentQuestion
// //                                   ? primaryGreen
// //                                   : (selectedAnswers.containsKey(i) ? Colors.black : primaryGreen.withOpacity(0.6)),
// //                               borderRadius: BorderRadius.circular(4),
// //                             ),
// //                             child: Text(
// //                               '${i + 1}',
// //                               style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               // --- BOTTOM NAVIGATION ---
// //               Container(
// //                 padding: const EdgeInsets.all(12),
// //                 color: Colors.white,
// //                 child: Row(
// //                   children: [
// //                     Expanded(
// //                       child: ElevatedButton(
// //                         style: ElevatedButton.styleFrom(
// //                           backgroundColor: primaryGreen,
// //                           foregroundColor: Colors.white,
// //                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// //                         ),
// //                         onPressed: currentQuestion < totalQuestions - 1
// //                             ? () => setState(() => currentQuestion++)
// //                             : null,
// //                         child: Text(isUrdu ? 'اگلا' : 'Next'),
// //                       ),
// //                     ),
// //                     const SizedBox(width: 12),
// //                     Expanded(
// //                       child: OutlinedButton(
// //                         style: OutlinedButton.styleFrom(
// //                           side: BorderSide(color: primaryGreen),
// //                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// //                         ),
// //                         onPressed: currentQuestion > 0 ? () => setState(() => currentQuestion--) : null,
// //                         child: Text(
// //                           isUrdu ? 'پیچھے' : 'Previous',
// //                           style: TextStyle(color: primaryGreen),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // import 'dart:async';
// // import 'package:flutter/material.dart';

// // class UserTestScreen extends StatefulWidget {
// //   final String categoryId;
// //   final Map<String, dynamic> categoryData;
// //   final Map<String, dynamic> user;
// //   final String language;

// //   const UserTestScreen({
// //     super.key,
// //     required this.categoryId,
// //     required this.categoryData,
// //     required this.user,
// //     required this.language,
// //   });

// //   @override
// //   State<UserTestScreen> createState() => _UserTestScreenState();
// // }

// // class _UserTestScreenState extends State<UserTestScreen> {
// //   int currentQuestion = 0;
// //   Map<int, int> selectedAnswers = {};
// //   int timeLeft = 30 * 60; // 30 Minutes
// //   Timer? timer;
// //   bool testSubmitted = false;

// //   final Color primaryGreen = const Color(0xFF075C4B);

// //   List get questions => widget.categoryData['questions'] ?? [];
// //   int get totalQuestions => questions.length;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _startTimer();
// //   }

// //   void _startTimer() {
// //     timer = Timer.periodic(const Duration(seconds: 1), (t) {
// //       if (timeLeft > 0 && !testSubmitted) {
// //         setState(() => timeLeft--);
// //       } else {
// //         t.cancel();
// //         if (!testSubmitted) _goToDashboard();
// //       }
// //     });
// //   }

// //   void _goToDashboard() {
// //     if (testSubmitted) return;
// //     setState(() => testSubmitted = true);
// //     timer?.cancel();

// //     final isUrdu = widget.language == 'urdu';

// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (context) => Directionality(
// //         textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
// //         child: AlertDialog(
// //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
// //           content: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               const Icon(Icons.check_circle, color: Color(0xFF075C4B), size: 60),
// //               const SizedBox(height: 20),
// //               Text(
// //                 isUrdu ? 'شکریہ!' : 'Thank You!',
// //                 style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 10),
// //               Text(
// //                 isUrdu
// //                     ? 'آپ کو آپ کے نتائج کے بارے میں آگاہ کر دیا جائے گا۔'
// //                     : 'You will be notified about your results soon.',
// //                 textAlign: TextAlign.center,
// //                 style: const TextStyle(fontSize: 16),
// //               ),
// //             ],
// //           ),
// //           actions: [
// //             Center(
// //               child: ElevatedButton(
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: const Color(0xFF075C4B),
// //                   padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
// //                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
// //                 ),
// //                 onPressed: () {
// //                   Navigator.pop(context); // Close dialog
// //                   Navigator.pop(context); // Return to Dashboard
// //                 },
// //                 child: Text(
// //                   isUrdu ? 'ڈیش بورڈ پر واپس جائیں' : 'Back to Dashboard',
// //                   style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(height: 10),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   String _formatTime() {
// //     final min = timeLeft ~/ 60;
// //     final sec = timeLeft % 60;
// //     return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
// //   }

// //   String _getDisplayName(Map<String, dynamic> user) {
// //     // Try to get username from different possible fields
// //     final name = user['name']?.toString() ?? '';
// //     final email = user['email']?.toString() ?? '';
// //     final username = user['username']?.toString() ?? '';

// //     // If we have a name field that's not an email, use it
// //     if (name.isNotEmpty && !name.contains('@')) {
// //       return name;
// //     }

// //     // If we have a username field, use it
// //     if (username.isNotEmpty) {
// //       return username;
// //     }

// //     // If name is email or we only have email, extract username part
// //     if (email.contains('@')) {
// //       return email.split('@')[0];
// //     }

// //     // If name contains @ (it's an email), extract username part
// //     if (name.contains('@')) {
// //       return name.split('@')[0];
// //     }

// //     // Fallback
// //     return 'user1';
// //   }

// //   double get progress => totalQuestions == 0 ? 0 : selectedAnswers.length / totalQuestions;

// //   @override
// //   void dispose() {
// //     timer?.cancel();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final isUrdu = widget.language == 'urdu';
// //     final q = questions.isNotEmpty ? questions[currentQuestion] : null;

// //     if (q == null) {
// //       return const Scaffold(body: Center(child: CircularProgressIndicator()));
// //     }

// //     final questionText = isUrdu ? q['text'] : (q['englishText'] ?? q['text']);
// //     final options = isUrdu ? q['options'] : (q['englishOptions'] ?? q['options']);

// //     return Scaffold(
// //       body: SafeArea(
// //         child: Column(
// //           children: [
// //             // --- TOP BAR ---
// //             Container(
// //               width: double.infinity,
// //               height: 60,
// //               color: const Color(0xFF2D3E40),
// //               padding: const EdgeInsets.symmetric(horizontal: 10),
// //               child: Stack(
// //                 alignment: Alignment.center,
// //                 children: [
// //                   Positioned(
// //                     left: 0,
// //                     child: Column(
// //                       mainAxisAlignment: MainAxisAlignment.center,
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Text(
// //                           isUrdu ? 'سوال: ${currentQuestion + 1}' : 'Question: ${currentQuestion + 1}',
// //                           style: const TextStyle(color: Colors.white, fontSize: 11),
// //                         ),
// //                         Text(
// //                           isUrdu ? 'سیکشن: 1' : 'Section: 1',
// //                           style: const TextStyle(color: Colors.white, fontSize: 11),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                   Column(
// //                     mainAxisAlignment: MainAxisAlignment.center,
// //                     children: [
// //                       Text(
// //                         isUrdu ? 'سیکشن کا بقیہ وقت:' : 'Section Time Left:',
// //                         style: const TextStyle(color: Colors.white, fontSize: 10),
// //                       ),
// //                       Text(
// //                         _formatTime(),
// //                         style: const TextStyle(
// //                           color: Colors.white,
// //                           fontSize: 16,
// //                           fontWeight: FontWeight.bold,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   Positioned(
// //                     right: 0,
// //                     child: Column(
// //                       mainAxisAlignment: MainAxisAlignment.center,
// //                       children: [
// //                         GestureDetector(
// //                           onTap: _goToDashboard,
// //                           child: Container(
// //                             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
// //                             decoration: BoxDecoration(
// //                               color: const Color(0xFF1E8E8E),
// //                               borderRadius: BorderRadius.circular(4),
// //                             ),
// //                             child: Text(
// //                               isUrdu ? 'سیکشن مکمل کریں' : 'Finish Section',
// //                               textAlign: TextAlign.center,
// //                               style: const TextStyle(
// //                                 color: Colors.white,
// //                                 fontSize: 8.5,
// //                                 fontWeight: FontWeight.bold,
// //                               ),
// //                             ),
// //                           ),
// //                         ),
// //                         const SizedBox(height: 4),
// //                         Container(
// //                           width: 60,
// //                           padding: const EdgeInsets.symmetric(vertical: 2),
// //                           decoration: BoxDecoration(
// //                             color: Colors.grey.shade400,
// //                             borderRadius: BorderRadius.circular(4),
// //                           ),
// //                           child: Text(
// //                             '${(progress * 100).toInt()}%',
// //                             textAlign: TextAlign.center,
// //                             style: const TextStyle(
// //                               color: Colors.black,
// //                               fontSize: 9,
// //                               fontWeight: FontWeight.bold,
// //                             ),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             // --- CANDIDATE INFO BAR ---
// //             Container(
// //               height: 50,
// //               color: primaryGreen,
// //               padding: const EdgeInsets.symmetric(horizontal: 10),
// //               child: Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   Flexible(
// //                     child: Row(
// //                       mainAxisSize: MainAxisSize.min,
// //                       children: [
// //                         Text(
// //                           isUrdu ? 'امیدوار: ' : 'Candidate: ',
// //                           style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
// //                         ),
// //                         Flexible(
// //                           child: Text(
// //                             '${_getDisplayName(widget.user)}',
// //                             overflow: TextOverflow.ellipsis,
// //                             style: const TextStyle(color: Colors.white, fontSize: 11),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                   const SizedBox(width: 5),
// //                   Flexible(
// //                     child: Row(
// //                       mainAxisSize: MainAxisSize.min,
// //                       children: [
// //                         Text(
// //                           isUrdu ? 'ٹیسٹ: ' : 'Test: ',
// //                           style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
// //                         ),
// //                         Flexible(
// //                           child: Text(
// //                             isUrdu ? widget.categoryData['urduName'] : widget.categoryData['name'],
// //                             overflow: TextOverflow.ellipsis,
// //                             style: const TextStyle(color: Colors.white, fontSize: 11),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             // --- MAIN TEST AREA ---
// //             Expanded(
// //               child: Row(
// //                 children: [
// //                   Expanded(
// //                     child: Column(
// //                       children: [
// //                         Directionality(
// //                           textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
// //                           child: Container(
// //                             width: double.infinity,
// //                             margin: const EdgeInsets.all(12),
// //                             padding: const EdgeInsets.all(16),
// //                             decoration: BoxDecoration(
// //                               color: Colors.white,
// //                               borderRadius: BorderRadius.circular(12),
// //                               boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
// //                               border: Border.all(color: Colors.grey.shade200),
// //                             ),
// //                             child: Text(
// //                               questionText,
// //                               style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
// //                             ),
// //                           ),
// //                         ),
// //                         Expanded(
// //                           child: ListView.builder(
// //                             padding: const EdgeInsets.symmetric(horizontal: 12),
// //                             itemCount: options.length,
// //                             itemBuilder: (_, index) {
// //                               final selected = selectedAnswers[currentQuestion] == index;
// //                               return GestureDetector(
// //                                 onTap: () => setState(() => selectedAnswers[currentQuestion] = index),
// //                                 child: Directionality(
// //                                   textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
// //                                   child: Container(
// //                                     margin: const EdgeInsets.only(bottom: 10),
// //                                     padding: const EdgeInsets.all(12),
// //                                     decoration: BoxDecoration(
// //                                       color: selected ? primaryGreen.withOpacity(0.1) : Colors.white,
// //                                       borderRadius: BorderRadius.circular(10),
// //                                       border: Border.all(
// //                                         color: selected ? primaryGreen : Colors.grey.shade300,
// //                                         width: selected ? 2 : 1,
// //                                       ),
// //                                     ),
// //                                     child: Row(
// //                                       children: [
// //                                         Expanded(
// //                                           child: Text(
// //                                             options[index],
// //                                             style: const TextStyle(fontSize: 15),
// //                                           ),
// //                                         ),
// //                                         const SizedBox(width: 10),
// //                                         CircleAvatar(
// //                                           radius: 16,
// //                                           backgroundColor: selected ? primaryGreen : Colors.grey.shade200,
// //                                           child: Text(
// //                                             ['A', 'B', 'C', 'D'][index],
// //                                             style: TextStyle(color: selected ? Colors.white : Colors.black, fontSize: 13),
// //                                           ),
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   ),
// //                                 ),
// //                               );
// //                             },
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                   // SIDEBAR (Remains on right side)
// //                   Container(
// //                     width: 45,
// //                     decoration: BoxDecoration(
// //                       color: Colors.grey[50],
// //                       border: Border(left: BorderSide(color: Colors.grey.shade300)),
// //                     ),
// //                     child: ListView.builder(
// //                       itemCount: totalQuestions,
// //                       itemBuilder: (_, i) => GestureDetector(
// //                         onTap: () => setState(() => currentQuestion = i),
// //                         child: Container(
// //                           margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
// //                           height: 30,
// //                           alignment: Alignment.center,
// //                           decoration: BoxDecoration(
// //                             color: i == currentQuestion
// //                                 ? primaryGreen
// //                                 : (selectedAnswers.containsKey(i) ? Colors.black : primaryGreen.withOpacity(0.6)),
// //                             borderRadius: BorderRadius.circular(4),
// //                           ),
// //                           child: Text(
// //                             '${i + 1}',
// //                             style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             // --- BOTTOM NAVIGATION ---
// //             Container(
// //               padding: const EdgeInsets.all(12),
// //               color: Colors.white,
// //               child: Row(
// //                 children: [
// //                   Expanded(
// //                     child: ElevatedButton(
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: primaryGreen,
// //                         foregroundColor: Colors.white,
// //                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// //                       ),
// //                       onPressed: currentQuestion < totalQuestions - 1
// //                           ? () => setState(() => currentQuestion++)
// //                           : null,
// //                       child: Text(isUrdu ? 'اگلا' : 'Next'),
// //                     ),
// //                   ),
// //                   const SizedBox(width: 12),
// //                   Expanded(
// //                     child: OutlinedButton(
// //                       style: OutlinedButton.styleFrom(
// //                         side: BorderSide(color: primaryGreen),
// //                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// //                       ),
// //                       onPressed: currentQuestion > 0 ? () => setState(() => currentQuestion--) : null,
// //                       child: Text(
// //                         isUrdu ? 'پیچھے' : 'Previous',
// //                         style: TextStyle(color: primaryGreen),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }



// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_database/firebase_database.dart';

// class UserTestScreen extends StatefulWidget {
//   final String categoryId;
//   final Map<String, dynamic> categoryData;
//   final Map<String, dynamic> user;
//   final String language;

//   const UserTestScreen({
//     super.key,
//     required this.categoryId,
//     required this.categoryData,
//     required this.user,
//     required this.language,
//   });

//   @override
//   State<UserTestScreen> createState() => _UserTestScreenState();
// }

// class _UserTestScreenState extends State<UserTestScreen> {
//   int currentQuestion = 0;
//   Map<int, int> selectedAnswers = {};
//   int timeLeft = 30 * 60;
//   Timer? timer;
//   bool testSubmitted = false;
//   bool isSaving = false;

//   final Color primaryGreen = const Color(0xFF075C4B);
//   final Color headerColor =const Color(0xFF075C4B); 
//   final Color timerBarColor = Colors.grey[850]!; // Grey color for timer section
//   final Color answeredGrey = Colors.grey[400]!;
//   List<Map<String, dynamic>> questions = [];
//   bool isLoading = true;

//   User? currentUser;
//   DatabaseReference? currentTestRef;
//   DateTime? testStartTime;

//   int get totalQuestions => questions.length;

//   @override
//   void initState() {
//     super.initState();
//     currentUser = FirebaseAuth.instance.currentUser;
//     testStartTime = DateTime.now();
//     _loadQuestionsFromCategory();
//   }

//   void _loadQuestionsFromCategory() {
//     final rawQuestions = widget.categoryData['questions'];

//     if (rawQuestions != null) {
//       if (rawQuestions is Map) {
//         questions = rawQuestions.values
//             .map((e) => Map<String, dynamic>.from(e))
//             .toList();
//       } else if (rawQuestions is List) {
//         questions = rawQuestions
//             .map((e) => Map<String, dynamic>.from(e))
//             .toList();
//       } else {
//         questions = [];
//       }
//     } else {
//       questions = [];
//     }

//     questions.sort((a, b) => (a['id'] ?? 0).compareTo(b['id'] ?? 0));
//     isLoading = false;

//     if (questions.isNotEmpty) {
//       _startTimer();
//       _startTestRecord();
//     }

//     setState(() {});
//   }

//   Future<void> _startTestRecord() async {
//     currentUser = FirebaseAuth.instance.currentUser;
//     if (currentUser == null || currentUser!.uid.isEmpty) return;

//     try {
//       // Check if testResults node exists and initialize if needed
//       final testResultsRef = FirebaseDatabase.instance
//           .ref()
//           .child('testResults')
//           .child(currentUser!.uid);

//       final snapshot = await testResultsRef.get();
//       if (!snapshot.exists || snapshot.value is String) {
//         await testResultsRef.set({});
//       }

//       final categoryRef = testResultsRef.child(widget.categoryId);
//       currentTestRef = categoryRef.push();

//       await currentTestRef!.set({
//         'userId': currentUser!.uid,
//         'uid': currentUser!.uid,
//         'email': currentUser!.email ?? 'unknown',
//         'categoryId': widget.categoryId,
//         'status': 'inProgress',
//         'startTime': ServerValue.timestamp,
//         'timestamp': ServerValue.timestamp,
//         'totalQuestions': questions.length,
//       });

//       await currentTestRef!.onDisconnect().remove();
//       debugPrint("✅ Test record started → ${currentTestRef!.path}");
//     } catch (e) {
//       debugPrint("❌ Error starting test record: $e");
//     }
//   }

//   int _calculateScore() {
//     int score = 0;
//     for (int i = 0; i < questions.length; i++) {
//       final q = questions[i];
//       final selectedIndex = selectedAnswers[i];
//       if (selectedIndex == null) continue;
//       final correctIndex = q['correctAnswer'];
//       if (correctIndex != null && correctIndex == selectedIndex) score++;
//     }
//     return score;
//   }

//   void _startTimer() {
//     timer = Timer.periodic(const Duration(seconds: 1), (t) {
//       if (timeLeft > 0 && !testSubmitted) {
//         setState(() => timeLeft--);
//       } else {
//         t.cancel();
//         if (!testSubmitted) _submitTest();
//       }
//     });
//   }

//   Future<void> _submitTest() async {
//     if (testSubmitted) return;

//     setState(() {
//       testSubmitted = true;
//       isSaving = true;
//     });
//     timer?.cancel();

//     await _saveResultToFirebase();
//     setState(() => isSaving = false);

//     if (!mounted) return;

//     final isUrdu = widget.language == 'urdu';

//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => Directionality(
//         textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
//         child: AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(15),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Icon(
//                 Icons.check_circle,
//                 color: Color(0xFF075C4B),
//                 size: 60,
//               ),
//               const SizedBox(height: 20),
//               Text(
//                 isUrdu ? 'شکریہ!' : 'Thank You!',
//                 style: const TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Text(
//                 isUrdu
//                     ? 'آپ کو آپ کے نتائج کے بارے میں آگاہ کر دیا جائے گا۔'
//                     : 'You will be notified about your results soon.',
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//           actions: [
//             Center(
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(backgroundColor: primaryGreen),
//                 onPressed: () {
//                   Navigator.pop(context);
//                   Navigator.pop(context);
//                 },
//                 child: Text(
//                   isUrdu ? 'ڈیش بورڈ پر واپس جائیں' : 'Back to Dashboard',
//                   style: const TextStyle(color: Colors.white),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _saveResultToFirebase() async {
//     currentUser = FirebaseAuth.instance.currentUser;
//     if (currentUser == null || currentUser!.uid.isEmpty) return;

//     try {
//       await currentTestRef?.onDisconnect().cancel();

//       final score = _calculateScore();
//       final total = questions.length;
//       final percentage = total > 0 ? (score / total) * 100 : 0.0;
//       final passed = percentage >= 60;
//       final status = passed ? 'Passed' : 'Failed';

//       final endTime = DateTime.now();
//       final startTime = testStartTime ?? endTime;
//       final duration = endTime.difference(startTime);
//       final timeSpent =
//           '${duration.inMinutes.toString().padLeft(2, '0')}:'
//           '${(duration.inSeconds % 60).toString().padLeft(2, '0')}';

//       final Map<String, dynamic> answersMap = {};
//       selectedAnswers.forEach((key, value) {
//         answersMap[key.toString()] = value;
//       });

//       if (currentTestRef == null) {
//         final testResultsRef = FirebaseDatabase.instance
//             .ref()
//             .child('testResults')
//             .child(currentUser!.uid);

//         final snapshot = await testResultsRef.get();
//         if (!snapshot.exists || snapshot.value is String) {
//           await testResultsRef.set({});
//         }

//         final categoryRef = testResultsRef.child(widget.categoryId);
//         currentTestRef = categoryRef.push();
//       }

//       await currentTestRef!.update({
//         'userId': currentUser!.uid,
//         'uid': currentUser!.uid,
//         'email': currentUser!.email ?? 'unknown',
//         'categoryId': widget.categoryId,
//         'score': score,
//         'totalQuestions': total,
//         'total': total,
//         'percentage': percentage.toStringAsFixed(1),
//         'passed': passed,
//         'status': status,
//         'answers': answersMap,
//         'startTime': startTime.toUtc().toIso8601String(),
//         'endTime': endTime.toUtc().toIso8601String(),
//         'submittedAt': endTime.toUtc().toIso8601String(),
//         'completedAt': endTime.toUtc().toIso8601String(),
//         'timestamp': ServerValue.timestamp,
//         'timeSpent': timeSpent,
//       });

//       final userRef = FirebaseDatabase.instance
//           .ref()
//           .child('users')
//           .child(currentUser!.uid);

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
//         'testsTaken': currentCount + 1,
//       });

//       debugPrint("✅ Test saved → score: $score/$total ($status)");
//     } catch (e) {
//       debugPrint("❌ Error saving test result: $e");
//     }
//   }

//   String _formatTime() {
//     final min = timeLeft ~/ 60;
//     final sec = timeLeft % 60;
//     return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
//   }

//   // Get category display name
//   String get categoryDisplayName {
//     final name =
//         widget.categoryData['name'] ??
//         widget.categoryData['englishName'] ??
//         widget.categoryId;
//     return name.toString();
//   }

//   // Get candidate name from user map
//   String get candidateName {
//     return widget.user['name'] ??
//         widget.user['display_name'] ??
//         widget.user['email'] ??
//         'Candidate';
//   }

//   // Progress percentage
//   double get progressPercent {
//     if (totalQuestions == 0) return 0;
//     return (selectedAnswers.length / totalQuestions);
//   }

//   @override
//   void dispose() {
//     timer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isUrdu = widget.language == 'urdu';

//     if (isLoading) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     if (questions.isEmpty) {
//       return const Scaffold(body: Center(child: Text("No questions found")));
//     }

//     final q = questions[currentQuestion];
//     final questionText = isUrdu ? q['text'] ?? '' : q['englishText'] ?? '';

//     final List<dynamic> rawOptions = isUrdu
//         ? ((q['options'] ?? []) is List
//               ? q['options']
//               : (q['options'] as Map).values.toList())
//         : ((q['englishOptions'] ?? []) is List
//               ? q['englishOptions']
//               : (q['englishOptions'] as Map).values.toList());

//     // Option labels A, B, C, D...
//     const optionLabels = ['A', 'B', 'C', 'D', 'E', 'F'];

//     return Scaffold(
//       backgroundColor: const Color(0xFFF0F4F0),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // ── TOP HEADER (split into two parts) ──
//             Column(
//               children: [
//                 // Top part - Timer section (Grey)
//                 Container(
//                   color: timerBarColor,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 8,
//                   ),
//                   child: Row(
//                     children: [
//                       // Left: Question & Section info
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               isUrdu
//                                   ? 'سوال: ${currentQuestion + 1}'
//                                   : 'Question: ${currentQuestion + 1}',
//                               style: const TextStyle(
//                                 color: Colors.white70,
//                                 fontSize: 11,
//                               ),
//                             ),
//                             Text(
//                               isUrdu ? 'حصہ: 1' : 'Section: 1',
//                               style: const TextStyle(
//                                 color: Colors.white70,
//                                 fontSize: 11,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       // Center: Timer
//                       Column(
//                         children: [
//                           Text(
//                             isUrdu ? 'سیشن وقت باقی:' : 'Session Time Left:',
//                             style: const TextStyle(
//                               color: Colors.white60,
//                               fontSize: 10,
//                             ),
//                           ),
//                           Text(
//                             _formatTime(),
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               letterSpacing: 2,
//                             ),
//                           ),
//                         ],
//                       ),

//                       // Right: Finish Section button + progress
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             GestureDetector(
//                               onTap: (testSubmitted || isSaving)
//                                   ? null
//                                   : _submitTest,
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 10,
//                                   vertical: 5,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: primaryGreen,
//                                   borderRadius: BorderRadius.circular(4),
//                                 ),
//                                 child: Text(
//                                   isUrdu ? 'سیکشن ختم کریں' : 'Finish Section',
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 10,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             // Progress bar
//                             SizedBox(
//                               width: 80,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.end,
//                                 children: [
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(4),
//                                     child: LinearProgressIndicator(
//                                       value: progressPercent,
//                                       backgroundColor: Colors.white24,
//                                       valueColor:
//                                           const AlwaysStoppedAnimation<Color>(
//                                             Colors.greenAccent,
//                                           ),
//                                       minHeight: 6,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 2),
//                                   Text(
//                                     '${(progressPercent * 100).toInt()}%',
//                                     style: const TextStyle(
//                                       color: Colors.white60,
//                                       fontSize: 9,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // Bottom part - Candidate & Test info (Green)
//                 Container(
//                   color: headerColor,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 8,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         (isUrdu ? 'امیدوار: ' : 'Candidate: ') + candidateName,
//                         style: const TextStyle(
//                           color: Colors.white70,
//                           fontSize: 11,
//                         ),
//                       ),
//                       Text(
//                         (isUrdu ? 'ٹیسٹ: ' : 'Test: ') + categoryDisplayName,
//                         style: const TextStyle(
//                           color: Colors.white70,
//                           fontSize: 11,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),

//             // Saving banner
//             if (isSaving)
//               Container(
//                 width: double.infinity,
//                 color: Colors.amber.shade100,
//                 padding: const EdgeInsets.symmetric(vertical: 6),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     SizedBox(
//                       width: 14,
//                       height: 14,
//                       child: CircularProgressIndicator(strokeWidth: 2),
//                     ),
//                     SizedBox(width: 8),
//                     Text(
//                       "Saving your results...",
//                       style: TextStyle(fontSize: 12),
//                     ),
//                   ],
//                 ),
//               ),

//             // ── MAIN BODY ──
//             Expanded(
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // ── LEFT: Question + Options ──
//                   Expanded(
//                     child: ListView(
//                       padding: const EdgeInsets.all(14),
//                       children: [
//                         // Question card
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.all(14),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(8),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.06),
//                                 blurRadius: 4,
//                                 offset: const Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           child: Text(
//                             questionText,
//                             style: const TextStyle(
//                               fontSize: 15,
//                               fontWeight: FontWeight.w600,
//                               color: Color(0xFF1A1A1A),
//                               height: 1.4,
//                             ),
//                             textDirection: isUrdu
//                                 ? TextDirection.rtl
//                                 : TextDirection.ltr,
//                           ),
//                         ),

//                         const SizedBox(height: 14),

//                         // Options
//                         ...List.generate(rawOptions.length, (index) {
//                           final selected =
//                               selectedAnswers[currentQuestion] == index;
//                           final label = index < optionLabels.length
//                               ? optionLabels[index]
//                               : '${index + 1}';

//                           return GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 selectedAnswers[currentQuestion] = index;
//                               });
//                             },
//                             child: Container(
//                               margin: const EdgeInsets.only(bottom: 10),
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 12,
//                                 vertical: 12,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: selected
//                                     ? primaryGreen.withOpacity(0.08)
//                                     : Colors.white,
//                                 borderRadius: BorderRadius.circular(8),
//                                 border: Border.all(
//                                   color: selected
//                                       ? primaryGreen
//                                       : Colors.grey.shade300,
//                                   width: selected ? 1.5 : 1,
//                                 ),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withOpacity(0.04),
//                                     blurRadius: 3,
//                                     offset: const Offset(0, 1),
//                                   ),
//                                 ],
//                               ),
//                               child: Row(
//                                 textDirection: isUrdu
//                                     ? TextDirection.rtl
//                                     : TextDirection.ltr,
//                                 children: [
//                                   // Option text
//                                   Expanded(
//                                     child: Text(
//                                       rawOptions[index].toString(),
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: selected
//                                             ? primaryGreen
//                                             : const Color(0xFF2D2D2D),
//                                         fontWeight: selected
//                                             ? FontWeight.w600
//                                             : FontWeight.normal,
//                                       ),
//                                       textDirection: isUrdu
//                                           ? TextDirection.rtl
//                                           : TextDirection.ltr,
//                                     ),
//                                   ),

//                                   // Letter badge (A/B/C/D) on right
//                                   Container(
//                                     width: 28,
//                                     height: 28,
//                                     alignment: Alignment.center,
//                                     decoration: BoxDecoration(
//                                       color: selected
//                                           ? primaryGreen
//                                           : Colors.grey.shade200,
//                                       borderRadius: BorderRadius.circular(4),
//                                     ),
//                                     child: Text(
//                                       label,
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.bold,
//                                         color: selected
//                                             ? Colors.white
//                                             : Colors.grey.shade600,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         }),

//                         const SizedBox(height: 20),

//                         // Next / Previous buttons
//                         Row(
//                           children: [
//                             // Next button
//                             Expanded(
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: primaryGreen,
//                                   padding: const EdgeInsets.symmetric(
//                                     vertical: 14,
//                                   ),
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   elevation: 2,
//                                 ),
//                                 onPressed: (testSubmitted || isSaving)
//                                     ? null
//                                     : currentQuestion < totalQuestions - 1
//                                     ? () => setState(() => currentQuestion++)
//                                     : _submitTest,
//                                 child: Text(
//                                   currentQuestion < totalQuestions - 1
//                                       ? (isUrdu ? 'اگلا' : 'Next')
//                                       : (isUrdu
//                                             ? 'ٹیسٹ جمع کریں'
//                                             : 'Submit Test'),
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 15,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ),

//                             // Previous button (only if not first question)
//                             if (currentQuestion > 0) ...[
//                               const SizedBox(width: 10),
//                               Expanded(
//                                 child: OutlinedButton(
//                                   style: OutlinedButton.styleFrom(
//                                     padding: const EdgeInsets.symmetric(
//                                       vertical: 14,
//                                     ),
//                                     side: BorderSide(color: primaryGreen),
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                   ),
//                                   onPressed: () =>
//                                       setState(() => currentQuestion--),
//                                   child: Text(
//                                     isUrdu ? 'پچھلا' : 'Previous',
//                                     style: TextStyle(
//                                       color: primaryGreen,
//                                       fontSize: 15,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),

//                   // ── RIGHT SIDEBAR: Question number grid ──
//                   Container(
//                     width: 44,
//                     color: const Color(0xFFE8EDE8),
//                     padding: const EdgeInsets.symmetric(vertical: 10),
//                     child: ListView.builder(
//                       itemCount: totalQuestions,
//                       itemBuilder: (context, index) {
//                         final isCurrentQ = index == currentQuestion;
//                         final isAnswered = selectedAnswers.containsKey(index);

//                         Color boxColor;
//                         Color textColor;

//                         if (isCurrentQ) {
//                           boxColor = primaryGreen;
//                           textColor = Colors.white;
//                         } else if (isAnswered) {
//                           boxColor = const Color.fromARGB(255, 151, 156, 151);
//                           textColor = Colors.white;
//                         } else {
//                           boxColor = Colors.white;
//                           textColor = Colors.grey.shade700;
//                         }

//                         return GestureDetector(
//                           onTap: () => setState(() => currentQuestion = index),
//                           child: Container(
//                             margin: const EdgeInsets.symmetric(
//                               horizontal: 6,
//                               vertical: 3,
//                             ),
//                             height: 30,
//                             decoration: BoxDecoration(
//                               color: boxColor,
//                               borderRadius: BorderRadius.circular(4),
//                               border: Border.all(
//                                 color: isCurrentQ
//                                     ? primaryGreen
//                                     : Colors.grey.shade300,
//                               ),
//                             ),
//                             alignment: Alignment.center,
//                             child: Text(
//                               '${index + 1}',
//                               style: TextStyle(
//                                 fontSize: 11,
//                                 fontWeight: FontWeight.bold,
//                                 color: textColor,
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class UserTestScreen extends StatefulWidget {
  final String categoryId;
  final Map<String, dynamic> categoryData;
  final Map<String, dynamic> user;
  final String language;
  final String? assignmentId; // Added assignmentId parameter

  const UserTestScreen({
    super.key,
    required this.categoryId,
    required this.categoryData,
    required this.user,
    required this.language,
    this.assignmentId, // Add this line
  });

  @override
  State<UserTestScreen> createState() => _UserTestScreenState();
}

class _UserTestScreenState extends State<UserTestScreen> {
  int currentQuestion = 0;
  Map<int, int> selectedAnswers = {};
  int timeLeft = 30 * 60;
  Timer? timer;
  bool testSubmitted = false;
  bool isSaving = false;

  final Color primaryGreen = const Color(0xFF075C4B);
  final Color headerColor = const Color(0xFF075C4B); 
  final Color timerBarColor = Colors.grey[850]!;
  final Color answeredGrey = Colors.grey[400]!;
  List<Map<String, dynamic>> questions = [];
  bool isLoading = true;

  User? currentUser;
  DatabaseReference? currentTestRef;
  DateTime? testStartTime;

  int get totalQuestions => questions.length;

  @override
  void initState() {
    super.initState();
    currentUser = FirebaseAuth.instance.currentUser;
    testStartTime = DateTime.now();
    _loadQuestionsFromCategory();
  }

  void _loadQuestionsFromCategory() {
    final rawQuestions = widget.categoryData['questions'];

    if (rawQuestions != null) {
      if (rawQuestions is Map) {
        questions = rawQuestions.values
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      } else if (rawQuestions is List) {
        questions = rawQuestions
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      } else {
        questions = [];
      }
    } else {
      questions = [];
    }

    questions.sort((a, b) => (a['id'] ?? 0).compareTo(b['id'] ?? 0));
    isLoading = false;

    if (questions.isNotEmpty) {
      _startTimer();
      _startTestRecord();
    }

    setState(() {});
  }

  Future<void> _startTestRecord() async {
    currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null || currentUser!.uid.isEmpty) return;

    try {
      // Check if testResults node exists and initialize if needed
      final testResultsRef = FirebaseDatabase.instance
          .ref()
          .child('testResults')
          .child(currentUser!.uid);

      final snapshot = await testResultsRef.get();
      if (!snapshot.exists || snapshot.value is String) {
        await testResultsRef.set({});
      }

      final categoryRef = testResultsRef.child(widget.categoryId);
      currentTestRef = categoryRef.push();

      Map<String, dynamic> testData = {
        'userId': currentUser!.uid,
        'uid': currentUser!.uid,
        'email': currentUser!.email ?? 'unknown',
        'categoryId': widget.categoryId,
        'status': 'inProgress',
        'startTime': ServerValue.timestamp,
        'timestamp': ServerValue.timestamp,
        'totalQuestions': questions.length,
      };

      // Add assignmentId if it exists
      if (widget.assignmentId != null) {
        testData['assignmentId'] = widget.assignmentId;
      }

      await currentTestRef!.set(testData);

      await currentTestRef!.onDisconnect().remove();
      debugPrint("✅ Test record started → ${currentTestRef!.path}");
    } catch (e) {
      debugPrint("❌ Error starting test record: $e");
    }
  }

  int _calculateScore() {
    int score = 0;
    for (int i = 0; i < questions.length; i++) {
      final q = questions[i];
      final selectedIndex = selectedAnswers[i];
      if (selectedIndex == null) continue;
      final correctIndex = q['correctAnswer'];
      if (correctIndex != null && correctIndex == selectedIndex) score++;
    }
    return score;
  }

  void _startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (timeLeft > 0 && !testSubmitted) {
        setState(() => timeLeft--);
      } else {
        t.cancel();
        if (!testSubmitted) _submitTest();
      }
    });
  }

  /// Marks the assigned test as completed by removing it from assignedTests
  Future<void> _completeAssignedTest() async {
    try {
      // Get user ID from multiple possible sources
      final userId = widget.user['uid'] ?? 
                     widget.user['id'] ?? 
                     currentUser?.uid ?? 
                     FirebaseAuth.instance.currentUser?.uid;
      
      debugPrint('🔍 _completeAssignedTest - User ID: $userId');
      debugPrint('🔍 _completeAssignedTest - Category: ${widget.categoryId}');
      debugPrint('🔍 _completeAssignedTest - Assignment ID: ${widget.assignmentId}');
      
      if (userId == null) {
        debugPrint('❌ User ID not found for completing assigned test');
        return;
      }
      
      bool removed = false;
      
      // Try multiple possible paths where assignments might be stored
      
      // Path 1: Direct category ID (most common)
      try {
        final path1 = FirebaseDatabase.instance
            .ref('users/$userId/assignedTests/${widget.categoryId}');
        final snapshot1 = await path1.get();
        
        if (snapshot1.exists) {
          debugPrint('🔍 Found at path1, data: ${snapshot1.value}');
          await path1.remove();
          debugPrint('✅ Removed from users/$userId/assignedTests/${widget.categoryId}');
          removed = true;
        }
      } catch (e) {
        debugPrint('⚠️ Error checking path1: $e');
      }
      
      // Path 2: If category ID might have different format (e.g., 'loading' vs 'Loading/Unloading')
      if (!removed) {
        try {
          // Get all assigned tests for this user
          final allAssignedRef = FirebaseDatabase.instance
              .ref('users/$userId/assignedTests');
          final snapshot = await allAssignedRef.get();
          
          if (snapshot.exists) {
            final data = Map<String, dynamic>.from(snapshot.value as Map);
            debugPrint('🔍 All assigned tests: $data');
            
            // Look for any assignment that matches this category
            String? keyToDelete;
            data.forEach((key, value) {
              if (value is Map) {
                final catId = value['categoryId']?.toString().toLowerCase();
                final catName = value['categoryName']?.toString().toLowerCase();
                final currentCat = widget.categoryId.toLowerCase();
                
                if (catId == currentCat || 
                    (catName != null && catName.contains(currentCat)) ||
                    key.toLowerCase() == currentCat) {
                  keyToDelete = key;
                  debugPrint('🔍 Found matching assignment with key: $key');
                }
              }
            });
            
            if (keyToDelete != null) {
              await allAssignedRef.child(keyToDelete!).remove();
              debugPrint('✅ Removed assignment with key: $keyToDelete');
              removed = true;
            }
          }
        } catch (e) {
          debugPrint('⚠️ Error checking all assignments: $e');
        }
      }
      
      // Path 3: If assignmentId is provided
      if (!removed && widget.assignmentId != null) {
        try {
          final assignmentPath = FirebaseDatabase.instance
              .ref('users/$userId/assignedTests/${widget.assignmentId}');
          final snapshot = await assignmentPath.get();
          
          if (snapshot.exists) {
            await assignmentPath.remove();
            debugPrint('✅ Removed using assignmentId: ${widget.assignmentId}');
            removed = true;
          }
        } catch (e) {
          debugPrint('⚠️ Error removing by assignmentId: $e');
        }
      }
      
      // Also update the assignments node if assignmentId exists
      if (widget.assignmentId != null) {
        try {
          final assignmentRef = FirebaseDatabase.instance
              .ref('assignments/${widget.assignmentId}');
          final snapshot = await assignmentRef.get();
          
          if (snapshot.exists) {
            await assignmentRef.update({
              'status': 'completed',
              'completedAt': DateTime.now().toIso8601String(),
              'score': _calculateScore(),
              'totalQuestions': questions.length,
            });
            debugPrint('✅ Assignment ${widget.assignmentId} marked as completed');
          }
        } catch (e) {
          debugPrint('⚠️ Error updating assignments node: $e');
        }
      }
      
      if (!removed) {
        debugPrint('⚠️ Could not find any assigned test to remove');
      } else {
        debugPrint('✅ Test completion process finished successfully');
      }
      
    } catch (e) {
      debugPrint('❌ Error in _completeAssignedTest: $e');
      debugPrint('❌ Stack trace: ${StackTrace.current}');
    }
  }

  Future<void> _submitTest() async {
    if (testSubmitted) return;

    setState(() {
      testSubmitted = true;
      isSaving = true;
    });
    timer?.cancel();

    await _saveResultToFirebase();
    
    // Mark the assigned test as completed (remove from assignedTests)
    await _completeAssignedTest();
    
    setState(() => isSaving = false);

    if (!mounted) return;

    final isUrdu = widget.language == 'urdu';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Directionality(
        textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle,
                color: Color(0xFF075C4B),
                size: 60,
              ),
              const SizedBox(height: 20),
              Text(
                isUrdu ? 'شکریہ!' : 'Thank You!',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                isUrdu
                    ? 'آپ کو آپ کے نتائج کے بارے میں آگاہ کر دیا جائے گا۔'
                    : 'You will be notified about your results soon.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: primaryGreen),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Text(
                  isUrdu ? 'ڈیش بورڈ پر واپس جائیں' : 'Back to Dashboard',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateAssignmentStatus() async {
    try {
      final score = _calculateScore();
      final total = questions.length;
      final percentage = total > 0 ? (score / total) * 100 : 0.0;
      final passed = percentage >= 60;
      final status = passed ? 'Passed' : 'Failed';

      // Update the assignment status in the assignments node
      final assignmentRef = FirebaseDatabase.instance
          .ref()
          .child('assignments')
          .child(widget.assignmentId!);

      await assignmentRef.update({
        'status': 'completed',
        'completedAt': DateTime.now().toIso8601String(),
        'score': score,
        'totalQuestions': total,
        'percentage': percentage,
        'passed': passed,
      });

      // Also update the user's assignment reference
      if (currentUser != null) {
        final userAssignmentRef = FirebaseDatabase.instance
            .ref()
            .child('users')
            .child(currentUser!.uid)
            .child('assignments')
            .child(widget.assignmentId!);

        await userAssignmentRef.update({
          'status': 'completed',
          'completedAt': DateTime.now().toIso8601String(),
          'score': score,
          'percentage': percentage,
          'passed': passed,
        });
      }

      debugPrint("✅ Assignment ${widget.assignmentId} marked as completed");
    } catch (e) {
      debugPrint("❌ Error updating assignment status: $e");
    }
  }

  Future<void> _saveResultToFirebase() async {
    currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null || currentUser!.uid.isEmpty) return;

    try {
      await currentTestRef?.onDisconnect().cancel();

      final score = _calculateScore();
      final total = questions.length;
      final percentage = total > 0 ? (score / total) * 100 : 0.0;
      final passed = percentage >= 60;
      final status = passed ? 'Passed' : 'Failed';

      final endTime = DateTime.now();
      final startTime = testStartTime ?? endTime;
      final duration = endTime.difference(startTime);
      final timeSpent =
          '${duration.inMinutes.toString().padLeft(2, '0')}:'
          '${(duration.inSeconds % 60).toString().padLeft(2, '0')}';

      final Map<String, dynamic> answersMap = {};
      selectedAnswers.forEach((key, value) {
        answersMap[key.toString()] = value;
      });

      if (currentTestRef == null) {
        final testResultsRef = FirebaseDatabase.instance
            .ref()
            .child('testResults')
            .child(currentUser!.uid);

        final snapshot = await testResultsRef.get();
        if (!snapshot.exists || snapshot.value is String) {
          await testResultsRef.set({});
        }

        final categoryRef = testResultsRef.child(widget.categoryId);
        currentTestRef = categoryRef.push();
      }

      Map<String, dynamic> resultData = {
        'userId': currentUser!.uid,
        'uid': currentUser!.uid,
        'email': currentUser!.email ?? 'unknown',
        'categoryId': widget.categoryId,
        'score': score,
        'totalQuestions': total,
        'total': total,
        'percentage': percentage.toStringAsFixed(1),
        'passed': passed,
        'status': status,
        'answers': answersMap,
        'startTime': startTime.toUtc().toIso8601String(),
        'endTime': endTime.toUtc().toIso8601String(),
        'submittedAt': endTime.toUtc().toIso8601String(),
        'completedAt': endTime.toUtc().toIso8601String(),
        'timestamp': ServerValue.timestamp,
        'timeSpent': timeSpent,
      };

      // Add assignmentId if it exists
      if (widget.assignmentId != null) {
        resultData['assignmentId'] = widget.assignmentId;
      }

      await currentTestRef!.update(resultData);

      final userRef = FirebaseDatabase.instance
          .ref()
          .child('users')
          .child(currentUser!.uid);

      final userSnap = await userRef.child('testsTaken').get();
      final currentCount = (userSnap.value as num?)?.toInt() ?? 0;

      await userRef.update({
        'lastActive': ServerValue.timestamp,
        'lastTestDate': endTime.toUtc().toIso8601String(),
        'lastTestCategory': widget.categoryId,
        'lastTestScore': score,
        'lastTestTotal': total,
        'lastTestPercentage': percentage.toStringAsFixed(1),
        'lastTestStatus': status,
        'lastTestTimeSpent': timeSpent,
        'testsTaken': currentCount + 1,
      });

      debugPrint("✅ Test saved → score: $score/$total ($status)");
    } catch (e) {
      debugPrint("❌ Error saving test result: $e");
    }
  }

  String _formatTime() {
    final min = timeLeft ~/ 60;
    final sec = timeLeft % 60;
    return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  }

  // Get category display name
  String get categoryDisplayName {
    final name =
        widget.categoryData['name'] ??
        widget.categoryData['englishName'] ??
        widget.categoryId;
    return name.toString();
  }

  // Get candidate name from user map
  String get candidateName {
    return widget.user['name'] ??
        widget.user['display_name'] ??
        widget.user['email'] ??
        'Candidate';
  }

  // Progress percentage
  double get progressPercent {
    if (totalQuestions == 0) return 0;
    return (selectedAnswers.length / totalQuestions);
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isUrdu = widget.language == 'urdu';

    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (questions.isEmpty) {
      return const Scaffold(body: Center(child: Text("No questions found")));
    }

    final q = questions[currentQuestion];
    final questionText = isUrdu ? q['text'] ?? '' : q['englishText'] ?? '';

    final List<dynamic> rawOptions = isUrdu
        ? ((q['options'] ?? []) is List
              ? q['options']
              : (q['options'] as Map).values.toList())
        : ((q['englishOptions'] ?? []) is List
              ? q['englishOptions']
              : (q['englishOptions'] as Map).values.toList());

    // Option labels A, B, C, D...
    const optionLabels = ['A', 'B', 'C', 'D', 'E', 'F'];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F0),
      body: SafeArea(
        child: Column(
          children: [
            // ── TOP HEADER (split into two parts) ──
            Column(
              children: [
                // Top part - Timer section (Grey)
                Container(
                  color: timerBarColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      // Left: Question & Section info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isUrdu
                                  ? 'سوال: ${currentQuestion + 1}'
                                  : 'Question: ${currentQuestion + 1}',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              isUrdu ? 'حصہ: 1' : 'Section: 1',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Center: Timer
                      Column(
                        children: [
                          Text(
                            isUrdu ? 'سیشن وقت باقی:' : 'Session Time Left:',
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 10,
                            ),
                          ),
                          Text(
                            _formatTime(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),

                      // Right: Finish Section button + progress
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            GestureDetector(
                              onTap: (testSubmitted || isSaving)
                                  ? null
                                  : _submitTest,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: primaryGreen,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  isUrdu ? 'سیکشن ختم کریں' : 'Finish Section',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            // Progress bar
                            SizedBox(
                              width: 80,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: LinearProgressIndicator(
                                      value: progressPercent,
                                      backgroundColor: Colors.white24,
                                      valueColor:
                                          const AlwaysStoppedAnimation<Color>(
                                            Colors.greenAccent,
                                          ),
                                      minHeight: 6,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${(progressPercent * 100).toInt()}%',
                                    style: const TextStyle(
                                      color: Colors.white60,
                                      fontSize: 9,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Bottom part - Candidate & Test info (Green)
                Container(
                  color: headerColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        (isUrdu ? 'امیدوار: ' : 'Candidate: ') + candidateName,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        (isUrdu ? 'ٹیسٹ: ' : 'Test: ') + categoryDisplayName,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Saving banner
            if (isSaving)
              Container(
                width: double.infinity,
                color: Colors.amber.shade100,
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Saving your results...",
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),

            // ── MAIN BODY ──
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── LEFT: Question + Options ──
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(14),
                      children: [
                        // Question card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            questionText,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1A1A1A),
                              height: 1.4,
                            ),
                            textDirection: isUrdu
                                ? TextDirection.rtl
                                : TextDirection.ltr,
                          ),
                        ),

                        const SizedBox(height: 14),

                        // Options
                        ...List.generate(rawOptions.length, (index) {
                          final selected =
                              selectedAnswers[currentQuestion] == index;
                          final label = index < optionLabels.length
                              ? optionLabels[index]
                              : '${index + 1}';

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedAnswers[currentQuestion] = index;
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? primaryGreen.withOpacity(0.08)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: selected
                                      ? primaryGreen
                                      : Colors.grey.shade300,
                                  width: selected ? 1.5 : 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 3,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Row(
                                textDirection: isUrdu
                                    ? TextDirection.rtl
                                    : TextDirection.ltr,
                                children: [
                                  // Option text
                                  Expanded(
                                    child: Text(
                                      rawOptions[index].toString(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: selected
                                            ? primaryGreen
                                            : const Color(0xFF2D2D2D),
                                        fontWeight: selected
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                      ),
                                      textDirection: isUrdu
                                          ? TextDirection.rtl
                                          : TextDirection.ltr,
                                    ),
                                  ),

                                  // Letter badge (A/B/C/D) on right
                                  Container(
                                    width: 28,
                                    height: 28,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: selected
                                          ? primaryGreen
                                          : Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      label,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: selected
                                            ? Colors.white
                                            : Colors.grey.shade600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),

                        const SizedBox(height: 20),

                        // Next / Previous buttons
                        Row(
                          children: [
                            // Next button
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryGreen,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  elevation: 2,
                                ),
                                onPressed: (testSubmitted || isSaving)
                                    ? null
                                    : currentQuestion < totalQuestions - 1
                                    ? () => setState(() => currentQuestion++)
                                    : _submitTest,
                                child: Text(
                                  currentQuestion < totalQuestions - 1
                                      ? (isUrdu ? 'اگلا' : 'Next')
                                      : (isUrdu
                                            ? 'ٹیسٹ جمع کریں'
                                            : 'Submit Test'),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            // Previous button (only if not first question)
                            if (currentQuestion > 0) ...[
                              const SizedBox(width: 10),
                              Expanded(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    side: BorderSide(color: primaryGreen),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onPressed: () =>
                                      setState(() => currentQuestion--),
                                  child: Text(
                                    isUrdu ? 'پچھلا' : 'Previous',
                                    style: TextStyle(
                                      color: primaryGreen,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),

                  // ── RIGHT SIDEBAR: Question number grid ──
                  Container(
                    width: 44,
                    color: const Color(0xFFE8EDE8),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: ListView.builder(
                      itemCount: totalQuestions,
                      itemBuilder: (context, index) {
                        final isCurrentQ = index == currentQuestion;
                        final isAnswered = selectedAnswers.containsKey(index);

                        Color boxColor;
                        Color textColor;

                        if (isCurrentQ) {
                          boxColor = primaryGreen;
                          textColor = Colors.white;
                        } else if (isAnswered) {
                          boxColor = const Color.fromARGB(255, 151, 156, 151);
                          textColor = Colors.white;
                        } else {
                          boxColor = Colors.white;
                          textColor = Colors.grey.shade700;
                        }

                        return GestureDetector(
                          onTap: () => setState(() => currentQuestion = index),
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            height: 30,
                            decoration: BoxDecoration(
                              color: boxColor,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: isCurrentQ
                                    ? primaryGreen
                                    : Colors.grey.shade300,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}