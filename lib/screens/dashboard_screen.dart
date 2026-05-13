// import 'package:flutter/material.dart';
// import 'package:training_app/screens/data/all_categories.dart';
// import 'package:training_app/screens/manual_guide.dart';

// class DashboardScreen extends StatefulWidget {
//   final Map<String, dynamic> user;
//   final VoidCallback onLogout;
//   final Map<String, dynamic> allCategoriesData;

//   const DashboardScreen({
//     super.key,
//     required this.user,
//     required this.onLogout,
//     required this.allCategoriesData,
//   });

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   String language = 'urdu';

//   void handleStartTest(String categoryId) {
//     final category = widget.allCategoriesData[categoryId];
//     final questions = category['questions'] as List?;

//     if (category == null || questions == null || questions.isEmpty) {
//       _showErrorSnackBar(
//         language == 'english'
//             ? 'No questions available for this category yet'
//             : 'اس زمرے کے لیے فی الحال کوئی سوالات دستیاب نہیں ہیں',
//       );
//       return;
//     }

//     if (categoryId == 'parkingWorker') {
//       _showManualGuide(categoryId);
//     } else {
//       print("Navigating to test: $categoryId");
//     }
//   }

//   void _showManualGuide(String categoryId) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => ManualGuideDialog(
//         language: language,
//         onStartTest: () {
//           Navigator.pop(context);
//           print("Navigating to test: $categoryId");
//         },
//         onClose: () => Navigator.pop(context),
//       ),
//     );
//   }

//   void _showErrorSnackBar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message), backgroundColor: Colors.red),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     bool isRTL = language == 'urdu';

//     final categories = widget.allCategoriesData.entries.map((e) {
//       final data = e.value;
//       return {
//         'id': e.key,
//         'name': data['name'],
//         'urduName': data['urduName'],
//         'questionCount':
//             data['questionCount'] ?? (data['questions']?.length ?? 0),
//         'icon': data['icon'] ?? '📋',
//       };
//     }).toList();

//     return Directionality(
//       textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF5F5F5),
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           elevation: 1,
//           title: Text(
//             widget.user['name'],
//             style: const TextStyle(color: Colors.black),
//           ),
//           actions: [
//             TextButton(
//               onPressed: widget.onLogout,
//               child: Text(
//                 language == 'english' ? 'Logout' : 'لاگ آؤٹ',
//                 style: const TextStyle(color: Colors.red),
//               ),
//             ),
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Welcome Section
//               Text(
//                 "${language == 'english' ? 'Welcome' : 'خوش آمدید'} ${widget.user['name']}!",
//                 style:
//                     const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 8),
//               Text(language == 'english'
//                   ? 'Select your test'
//                   : 'اپنا ٹیسٹ منتخب کریں'),
//               Text(
//                 "${language == 'urdu' ? 'کل زمروں کی تعداد' : 'Total Categories'}: ${categories.length}",
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 16),

//               /// ✅ GRID FITS SCREEN (NO SCROLL)
//               Expanded(
//                 child: GridView.builder(
//                   physics: const NeverScrollableScrollPhysics(),
//                   gridDelegate:
//                       const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 12,
//                     mainAxisSpacing: 12,
//                     childAspectRatio: 0.85,
//                   ),
//                   itemCount: categories.length,
//                   itemBuilder: (context, index) {
//                     final cat = categories[index];
//                     bool hasQuestions = cat['questionCount'] > 0;

//                     return Card(
//                       elevation: 2,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(12.0),
//                         child: Column(
//                           children: [
//                             Text(cat['icon'],
//                                 style: const TextStyle(fontSize: 40)),
//                             const SizedBox(height: 8),
//                             Text(
//                               language == 'urdu'
//                                   ? cat['urduName']
//                                   : cat['name'],
//                               textAlign: TextAlign.center,
//                               style: const TextStyle(
//                                   fontWeight: FontWeight.bold),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               "${language == 'urdu' ? 'سوالات' : 'Questions'}: ${cat['questionCount']}",
//                               style: const TextStyle(
//                                   fontSize: 12, color: Colors.grey),
//                             ),
//                             const Spacer(),
//                             ElevatedButton(
//                               onPressed: hasQuestions
//                                   ? () => handleStartTest(cat['id'])
//                                   : null,
//                               style: ElevatedButton.styleFrom(
//                                 minimumSize:
//                                     const Size(double.infinity, 36),
//                               ),
//                               child: Text(language == 'english'
//                                   ? 'Start Test'
//                                   : 'ٹیسٹ شروع کریں'),
//                             ),
//                             if (!hasQuestions)
//                               const Padding(
//                                 padding: EdgeInsets.only(top: 4),
//                                 child: Text(
//                                   'Coming soon',
//                                   style: TextStyle(
//                                       fontSize: 10,
//                                       color: Colors.orange),
//                                 ),
//                               ),
//                             if (cat['id'] == 'parkingWorker' &&
//                                 hasQuestions)
//                               const Padding(
//                                 padding: EdgeInsets.only(top: 4),
//                                 child: Text(
//                                   '📚 Manual guide',
//                                   style: TextStyle(
//                                       fontSize: 10,
//                                       color: Colors.green),
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:training_app/screens/test_screen.dart';

// class DashboardScreen extends StatefulWidget {
//   final Map<String, dynamic> user;
//   final VoidCallback onLogout;
//   final Map<String, dynamic> allCategoriesData;

//   const DashboardScreen({
//     super.key,
//     required this.user,
//     required this.onLogout,
//     required this.allCategoriesData,
//   });

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   String language = 'urdu';

//   List<Map<String, dynamic>> _getCategories() {
//     return widget.allCategoriesData.entries.map((entry) {
//       final value = entry.value;
//       return {
//         'id': entry.key,
//         'name': value['name'] ?? '',
//         'urduName': value['urduName'] ?? '',
//         'questionCount': (value['questions'] as List?)?.length ?? 0,
//         'icon': _getIconForCategory(entry.key),
//       };
//     }).toList();
//   }

// String _getIconForCategory(String categoryId) {
//   switch (categoryId) {
//     case 'salesman': return '💼';
//     case 'warehouse': return '📦';
//     case 'manufacturing': return '🏭';
//     case 'workshop': return '🔧';
//     case 'heavyDriver': return '🚚';
//     case 'concreteMixer': return '🧱';
//     case 'tailor': return '🧵';
//     case 'kitchen': return '👨‍🍳';
//     case 'construction': return '👷';
//     case 'loading': return '📦';
//     case 'painter': return '🎨';
//     case 'ecce': return '👶';
//     case 'autocad': return '💻';
//     case 'plumber': return '🔧';
//     case 'gasStation': return '⛽';
//     case 'ict': return '📱';
//     case 'fireWatcher': return '🔥';
//     case 'garden': return '🌿';
//     default: return '📋';
//   }
//   }

//   void _openTest(String categoryId) {
//     final category = widget.allCategoriesData[categoryId];
//     final questions = category?['questions'] as List?;

//     if (questions == null || questions.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           backgroundColor: Colors.red,
//           content: Text(
//             language == 'english'
//                 ? 'No questions available for this category'
//                 : 'اس زمرے کے لیے فی الحال سوالات دستیاب نہیں',
//           ),
//         ),
//       );
//       return;
//     }

//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => UserTestScreen(
//           categoryId: categoryId,
//           categoryData: category,
//           user: widget.user,
//           language: language,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isRTL = language == 'urdu';
//     final categories = _getCategories();

//     return Directionality(
//       textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF5F5F5),
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           elevation: 1,
//           title: Text(
//             widget.user['name'] ?? 'User',
//             style: const TextStyle(color: Colors.black),
//           ),
//           actions: [
//             TextButton(
//               onPressed: widget.onLogout,
//               child: Text(
//                 language == 'english' ? 'Logout' : 'لاگ آؤٹ',
//                 style: const TextStyle(color: Colors.red),
//               ),
//             ),
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "${language == 'english' ? 'Welcome' : 'خوش آمدید'} ${widget.user['name'] ?? ''}",
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 language == 'english'
//                     ? 'Select your test category'
//                     : 'اپنا ٹیسٹ زمرہ منتخب کریں',
//                 style: const TextStyle(color: Colors.grey, fontSize: 12),
//               ),
//               const SizedBox(height: 10),
//               Expanded(
//                 child: GridView.builder(
//                   itemCount: categories.length,
//                   physics: const BouncingScrollPhysics(),
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 10,
//                     mainAxisSpacing: 10,
//                     childAspectRatio: 0.95,
//                   ),
//                   itemBuilder: (context, index) {
//                     final cat = categories[index];
//                     final hasQuestions = cat['questionCount'] > 0;

//                     return Card(
//                       elevation: 1.5,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(cat['icon'], style: const TextStyle(fontSize: 30)),
//                             const SizedBox(height: 6),
//                             Text(
//                               language == 'urdu' ? cat['urduName'] : cat['name'],
//                               textAlign: TextAlign.center,
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                               style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               "${cat['questionCount']} ${language == 'urdu' ? 'سوالات' : 'Qs'}",
//                               style: const TextStyle(fontSize: 10, color: Colors.grey),
//                             ),
//                             const SizedBox(height: 6),
//                             SizedBox(
//                               width: double.infinity,
//                               height: 30,
//                               child: ElevatedButton(
//                                 onPressed: hasQuestions ? () => _openTest(cat['id']) : null,
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: hasQuestions
//                                       ? const Color(0xFF3F8858)
//                                       : Colors.grey[300],
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(6),
//                                   ),
//                                   padding: EdgeInsets.zero,
//                                 ),
//                                 child: Text(
//                                   language == 'english' ? 'Start' : 'شروع',
//                                   style: const TextStyle(fontSize: 10, color: Colors.white),
//                                 ),
//                               ),
//                             ),
//                             if (!hasQuestions)
//                               const Padding(
//                                 padding: EdgeInsets.only(top: 3),
//                                 child: Text(
//                                   'Coming Soon',
//                                   style: TextStyle(fontSize: 8, color: Colors.orange),
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// // }
// import 'package:flutter/material.dart';
// import 'package:training_app/screens/test_screen.dart';

// class DashboardScreen extends StatefulWidget {
//   final Map<String, dynamic> user;
//   final VoidCallback onLogout;
//   final Map<String, dynamic> allCategoriesData;

//   const DashboardScreen({
//     super.key,
//     required this.user,
//     required this.onLogout,
//     required this.allCategoriesData,
//   });

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   String language = 'urdu';

//   // آپ کا مطلوبہ رنگ
//   final Color primaryGreen = const Color(0xFF075C4B);

//   List<Map<String, dynamic>> _getCategories() {
//     return widget.allCategoriesData.entries.map((entry) {
//       final value = entry.value;
//       return {
//         'id': entry.key,
//         'name': value['name'] ?? '',
//         'urduName': value['urduName'] ?? '',
//         'questionCount': (value['questions'] as List?)?.length ?? 0,
//         'icon': _getIconForCategory(entry.key),
//       };
//     }).toList();
//   }

//   String _getIconForCategory(String categoryId) {
//     switch (categoryId) {
//       case 'salesman': return '💼';
//       case 'warehouse': return '📦';
//       case 'manufacturing': return '🏭';
//       case 'workshop': return '🔧';
//       case 'heavyDriver': return '🚚';
//       case 'concreteMixer': return '🧱';
//       case 'tailor': return '🧵';
//       case 'kitchen': return '👨‍🍳';
//       case 'construction': return '👷';
//       case 'loading': return '📦';
//       case 'painter': return '🎨';
//       case 'ecce': return '👶';
//       case 'autocad': return '💻';
//       case 'plumber': return '🔧';
//       case 'gasStation': return '⛽';
//       case 'ict': return '📱';
//       case 'fireWatcher': return '🔥';
//       case 'garden': return '🌿';
//       default: return '📋';
//     }
//   }

//   void _openTest(String categoryId) {
//     final category = widget.allCategoriesData[categoryId];
//     final questions = category?['questions'] as List?;

//     if (questions == null || questions.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           backgroundColor: Colors.red,
//           content: Text(
//             language == 'english'
//                 ? 'No questions available for this category'
//                 : 'اس زمرے کے لیے فی الحال سوالات دستیاب نہیں',
//           ),
//         ),
//       );
//       return;
//     }

//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => UserTestScreen(
//           categoryId: categoryId,
//           categoryData: category,
//           user: widget.user,
//           language: language,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isRTL = language == 'urdu';
//     final categories = _getCategories();

//     return Directionality(
//       textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF5F5F5),
//         // --- اپ گریڈ شدہ ایپ بار (User Bar) ---
//         appBar: AppBar(
//           backgroundColor: primaryGreen, // یوزر بار کا رنگ #075C4B
//           elevation: 1,
//           iconTheme: const IconThemeData(color: Colors.white),
//           title: Text(
//             widget.user['name'] ?? 'User',
//             style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//           ),
//           actions: [
//             // --- سفید لاگ آؤٹ بٹن اور سفید ٹیکسٹ ---
//             TextButton(
//               onPressed: widget.onLogout,
//               style: TextButton.styleFrom(
//                 foregroundColor: Colors.white, // ٹیکسٹ کا رنگ سفید
//               ),
//               child: Text(
//                 language == 'english' ? 'Logout' : 'لاگ آؤٹ',
//                 style: const TextStyle(
//                   color: Colors.white, // ٹیکسٹ کا رنگ سفید
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "${language == 'english' ? 'Welcome' : 'خوش آمدید'} ${widget.user['name'] ?? ''}",
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 language == 'english'
//                     ? 'Select your test category'
//                     : 'اپنا ٹیسٹ زمرہ منتخب کریں',
//                 style: const TextStyle(color: Colors.grey, fontSize: 12),
//               ),
//               const SizedBox(height: 10),
//               Expanded(
//                 child: GridView.builder(
//                   itemCount: categories.length,
//                   physics: const BouncingScrollPhysics(),
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 10,
//                     mainAxisSpacing: 10,
//                     childAspectRatio: 0.95,
//                   ),
//                   itemBuilder: (context, index) {
//                     final cat = categories[index];
//                     final hasQuestions = cat['questionCount'] > 0;

//                     return Card(
//                       elevation: 1.5,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(cat['icon'], style: const TextStyle(fontSize: 30)),
//                             const SizedBox(height: 6),
//                             Text(
//                               language == 'urdu' ? cat['urduName'] : cat['name'],
//                               textAlign: TextAlign.center,
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                               style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               "${cat['questionCount']} ${language == 'urdu' ? 'سوالات' : 'Qs'}",
//                               style: const TextStyle(fontSize: 10, color: Colors.grey),
//                             ),
//                             const SizedBox(height: 6),
//                             SizedBox(
//                               width: double.infinity,
//                               height: 30,
//                               child: ElevatedButton(
//                                 onPressed: hasQuestions ? () => _openTest(cat['id']) : null,
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: hasQuestions
//                                       ? primaryGreen // بٹن کا رنگ بھی اسی تھیم کے مطابق
//                                       : Colors.grey[300],
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(6),
//                                   ),
//                                   padding: EdgeInsets.zero,
//                                 ),
//                                 child: Text(
//                                   language == 'english' ? 'Start' : 'شروع',
//                                   style: const TextStyle(fontSize: 10, color: Colors.white),
//                                 ),
//                               ),
//                             ),
//                             if (!hasQuestions)
//                               const Padding(
//                                 padding: EdgeInsets.only(top: 3),
//                                 child: Text(
//                                   'Coming Soon',
//                                   style: TextStyle(fontSize: 8, color: Colors.orange),
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:training_app/screens/test_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:training_app/context/language_provider.dart';

// class DashboardScreen extends StatefulWidget {
//   final Map<String, dynamic> user;
//   final VoidCallback onLogout;
//   final Map<String, dynamic> allCategoriesData;

//   const DashboardScreen({
//     super.key,
//     required this.user,
//     required this.onLogout,
//     required this.allCategoriesData,
//   });

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final lang = context.watch<LanguageProvider>();

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(lang.t('dashboardTitle')),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: widget.onLogout,
//             tooltip: lang.t('logout'),
//           ),
//         ],
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             children: [
//               Text(
//                 '${lang.t('welcome')}, ${widget.user['name']}',
//                 style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 20),

//               ElevatedButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) =>U(
//                         categoryId: 'test',
//                         categoryData: {},
//                         user: widget.user,
//                         language: lang.language,
//                       ),
//                     ),
//                   );
//                 },
//                 child: Text(lang.t('goToTest')),
//               ),

//               const SizedBox(height: 20),

//               Text(
//                 lang.t('categories'),
//                 style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//               ),

//               const SizedBox(height: 10),

//               Expanded(
//                 child: ListView.builder(
//                   itemCount: widget.allCategoriesData.length,
//                   itemBuilder: (context, index) {
//                     final key = widget.allCategoriesData.keys.elementAt(index);
//                     final value = widget.allCategoriesData[key];

//                     return Card(
//                       child: ListTile(
//                         title: Text(lang.t(key)),
//                         subtitle: Text(value.toString()),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:training_app/context/language_provider.dart';
// import 'package:training_app/screens/manual_guide.dart';
// import 'package:training_app/screens/test_screen.dart';

// class DashboardScreen extends StatefulWidget {
//   final Map<String, dynamic> user;
//   final VoidCallback onLogout;
//   final Map<String, dynamic> allCategoriesData;

//   const DashboardScreen({
//     super.key,
//     required this.user,
//     required this.onLogout,
//     required this.allCategoriesData,
//   });

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {

//   String _getIconForCategory(String categoryId) {
//     switch (categoryId) {
//       case 'salesman': return '💼';
//       case 'warehouse': return '📦';
//       case 'manufacturing': return '🏭';
//       case 'workshop': return '🔧';
//       case 'heavyDriver': return '🚚';
//       case 'concreteMixer': return '🧱';
//       case 'tailor': return '🧵';
//       case 'kitchen': return '👨‍🍳';
//       case 'construction': return '👷';
//       case 'loading': return '📦';
//       case 'painter': return '🎨';
//       case 'ecce': return '👶';
//       case 'autocad': return '💻';
//       case 'plumber': return '🔧';
//       case 'gasStation': return '⛽';
//       case 'ict': return '📱';
//       case 'fireWatcher': return '🔥';
//       case 'garden': return '🌿';
//       default: return '📋';
//     }
//   }

//   void handleStartTest(String categoryId, String currentLang) {
//     final category = widget.allCategoriesData[categoryId];
//     final questions = category['questions'] as List?;

//     if (category == null || questions == null || questions.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(currentLang == 'english'
//             ? 'No questions available'
//             : 'سوالات دستیاب نہیں ہیں'),
//           backgroundColor: Colors.red),
//       );
//       return;
//     }

//     if (categoryId == 'parkingWorker') {
//       _showManualGuide(categoryId, currentLang);
//     } else {
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => UserTestScreen(
//             categoryId: categoryId,
//             categoryData: category,
//             language: currentLang,
//             user: widget.user,
//           ),
//         ),
//       );
//     }
//   }

//   void _showManualGuide(String categoryId, String currentLang) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => ManualGuideDialog(
//         language: currentLang,
//         onStartTest: () {
//           Navigator.pop(context);
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => UserTestScreen(
//                 categoryId: categoryId,
//                 categoryData: widget.allCategoriesData[categoryId],
//                 language: currentLang,
//                 user: widget.user,
//               ),
//             ),
//           );
//         },
//         onClose: () => Navigator.pop(context),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     // FIX APPLIED HERE:
//     final langProvider = context.watch<LanguageProvider>();
//     final String language = langProvider.language;
//     bool isRTL = langProvider.isRTL;

//     final categories = widget.allCategoriesData.entries.map((e) {
//       final data = e.value;
//       return {
//         'id': e.key,
//         'name': data['name'],
//         'urduName': data['urduName'],
//         'questionCount': data['questionCount'] ?? (data['questions']?.length ?? 0),
//       };
//     }).toList();

//     return Directionality(
//       textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF5F5F5),
//         appBar: AppBar(
//           backgroundColor: const Color(0xFF075C4B),
//           elevation: 0,
//           toolbarHeight: 50,
//           title: Text(
//             widget.user['name'],
//             style: const TextStyle(color: Colors.white, fontSize: 18),
//           ),
//           actions: [
//             TextButton(
//               onPressed: widget.onLogout,
//               child: Text(
//                 langProvider.t('logout'), // Using your translation helper
//                 style: const TextStyle(color: Colors.white),
//               ),
//             ),
//           ],
//           bottom: PreferredSize(
//             preferredSize: const Size.fromHeight(4.0),
//             child: Container(color: Colors.black, height: 4.0),
//           ),
//         ),
//         body: SingleChildScrollView(
//           child: Column(
//             children: [
//               Container(
//                 width: double.infinity,
//                 color: Colors.black,
//                 padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "${langProvider.t('welcome')} ${widget.user['name']}!",
//                       style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
//                     ),
//                     Text(
//                       language == 'urdu' ? 'اپنا ٹیسٹ منتخب کریں' : 'Select your test',
//                       style: const TextStyle(color: Colors.white70, fontSize: 14),
//                     ),
//                   ],
//                 ),
//               ),

//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "${language == 'urdu' ? 'کل زمروں کی تعداد' : 'Total Categories'}: ${categories.length}",
//                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
//                     ),
//                     const SizedBox(height: 16),
//                     GridView.builder(
//                       shrinkWrap: true,
//                       physics: const NeverScrollableScrollPhysics(),
//                       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 2,
//                         crossAxisSpacing: 12,
//                         mainAxisSpacing: 12,
//                         childAspectRatio: 0.88,
//                       ),
//                       itemCount: categories.length,
//                       itemBuilder: (context, index) {
//                         final cat = categories[index];
//                         bool hasQuestions = (cat['questionCount'] as int) > 0;

//                         return Card(
//                           elevation: 3,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                           child: Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.all(10),
//                                   decoration: BoxDecoration(
//                                     color: const Color(0xFF075C4B).withOpacity(0.1),
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: Text(
//                                     _getIconForCategory(cat['id']),
//                                     style: const TextStyle(fontSize: 26),
//                                   ),
//                                 ),
//                                 FittedBox(
//                                   fit: BoxFit.scaleDown,
//                                   child: Text(
//                                     language == 'urdu' ? cat['urduName'] : cat['name'],
//                                     style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
//                                   ),
//                                 ),
//                                 Text(
//                                   "${language == 'urdu' ? 'سوالات' : 'Questions'}: ${cat['questionCount']}",
//                                   style: const TextStyle(fontSize: 11, color: Colors.grey),
//                                 ),
//                                 SizedBox(
//                                   width: double.infinity,
//                                   height: 32,
//                                   child: ElevatedButton(
//                                     onPressed: hasQuestions ? () => handleStartTest(cat['id'], language) : null,
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: const Color(0xFF075C4B),
//                                       foregroundColor: Colors.white,
//                                       disabledBackgroundColor: Colors.grey,
//                                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
//                                       padding: EdgeInsets.zero,
//                                     ),
//                                     child: Text(
//                                       language == 'english' ? 'Start' : 'شروع کریں',
//                                       style: const TextStyle(fontSize: 11),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:training_app/context/language_provider.dart';
// import 'package:training_app/scree
// 
// ns/manual_guide.dart';
// import 'package:training_app/screens/test_screen.dart';
// import 'package:training_app/screens/language_selection_screen.dart';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:training_app/screens/data/all_categories.dart';

// class DashboardScreen extends StatefulWidget {
//   final Map<String, dynamic> user;
//   final VoidCallback onLogout;
//   final Map<String, dynamic> allCategoriesData; // kept for compatibility

//   const DashboardScreen({
//     super.key,
//     required this.user,
//     required this.onLogout,
//     required this.allCategoriesData,
//   });

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   Map<String, dynamic> _categoriesData = {};
//   bool _isLoading = true;
//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     _fetchAndSyncCategories();
//   }

//   /// Fetches categories from Firebase, then syncs any NEW local categories
//   /// that are missing from Firebase (does NOT overwrite existing ones).
//   Future<void> _fetchAndSyncCategories() async {
//     try {
//       final ref = FirebaseDatabase.instance.ref('categories');
//       final snapshot = await ref.get();

//       Map<String, dynamic> firebaseData = {};

//       if (snapshot.exists && snapshot.value != null) {
//         firebaseData = Map<String, dynamic>.from(snapshot.value as Map);
//       }

//       // Find categories that exist locally but are missing from Firebase
//       final localData = ALL_CATEGORIES_DATA;
//       final missingKeys = localData.keys
//           .where((key) => !firebaseData.containsKey(key))
//           .toList();

//       // Upload only the missing categories to Firebase
//       if (missingKeys.isNotEmpty) {
//         for (final categoryId in missingKeys) {
//           final categoryData = Map<String, dynamic>.from(
//             localData[categoryId] as Map,
//           );

//           final List rawQuestions = categoryData['questions'] as List? ?? [];

//           final List<Map<String, dynamic>> cleanQuestions = rawQuestions.map((
//             q,
//           ) {
//             final qMap = Map<String, dynamic>.from(q as Map);
//             return {
//               'id': qMap['id'],
//               'text': qMap['text'] ?? '',
//               'englishText': qMap['englishText'] ?? '',
//               'options': List<String>.from(qMap['options'] as List? ?? []),
//               'englishOptions': List<String>.from(
//                 qMap['englishOptions'] as List? ?? [],
//               ),
//               'correctAnswer': qMap['correctAnswer'],
//             };
//           }).toList();

//           final cleanCategory = {
//             'name': categoryData['name'] ?? categoryId,
//             'urduName': categoryData['urduName'] ?? categoryId,
//             'questionCount': cleanQuestions.length,
//             'questions': cleanQuestions,
//           };

//           await ref.child(categoryId).set(cleanCategory);
//           firebaseData[categoryId] = cleanCategory;
//         }
//       }

//       setState(() {
//         _categoriesData = firebaseData.isNotEmpty ? firebaseData : localData;
//         _isLoading = false;
//       });
//     } catch (e) {
//       // Fallback to local data on error
//       setState(() {
//         _categoriesData = widget.allCategoriesData;
//         _isLoading = false;
//         _error = 'Using offline data';
//       });
//     }
//   }

//   String _getDisplayName() {
//     String rawName =
//         widget.user['name'] ??
//         widget.user['display_name'] ??
//         widget.user['email'] ??
//         'User';
//     if (rawName.contains('@')) {
//       return rawName.split('@')[0];
//     }
//     return rawName;
//   }

//   String _getIconForCategory(String categoryId) {
//     switch (categoryId) {
//       case 'salesman':
//         return '💼';
//       case 'warehouse':
//         return '📦';
//       case 'manufacturing':
//         return '🏭';
//       case 'workshop':
//         return '🔧';
//       case 'heavyDriver':
//         return '🚚';
//       case 'concreteMixer':
//         return '🧱';
//       case 'tailor':
//         return '🧵';
//       case 'kitchen':
//         return '👨‍🍳';
//       case 'construction':
//         return '👷';
//       case 'loading':
//         return '📦';
//       case 'painter':
//         return '🎨';
//       case 'ecce':
//         return '👶';
//       case 'autocad':
//         return '💻';
//       case 'plumber':
//         return '🔧';
//       case 'gasStation':
//         return '⛽';
//       case 'ict':
//         return '📱';
//       case 'fireWatcher':
//         return '🔥';
//       case 'garden':
//         return '🌿';
//       case 'parkingWorker':
//         return '🅿️';
//       default:
//         return '📋';
//     }
//   }

//   void handleStartTest(String categoryId, String currentLang) {
//     final category = _categoriesData[categoryId];

//     if (category == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             currentLang == 'english' ? 'Category not found' : 'زمرہ نہیں ملا',
//           ),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }

//     // Safely get questions as list
//     List questions = [];
//     final rawQ = category['questions'];
//     if (rawQ is List) {
//       questions = rawQ;
//     } else if (rawQ is Map) {
//       questions = rawQ.values.toList();
//     }

//     if (questions.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             currentLang == 'english'
//                 ? 'No questions available'
//                 : 'سوالات دستیاب نہیں ہیں',
//           ),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }

//     if (categoryId == 'parkingWorker') {
//       _showManualGuide(categoryId, currentLang, category);
//     } else {
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => UserTestScreen(
//             categoryId: categoryId,
//             categoryData: Map<String, dynamic>.from(category),
//             language: currentLang,
//             user: widget.user,
//           ),
//         ),
//       );
//     }
//   }

//   void _showManualGuide(
//     String categoryId,
//     String currentLang,
//     dynamic category,
//   ) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => ManualGuideDialog(
//         language: currentLang,
//         onStartTest: () {
//           Navigator.pop(context);
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => UserTestScreen(
//                 categoryId: categoryId,
//                 categoryData: Map<String, dynamic>.from(category),
//                 language: currentLang,
//                 user: widget.user,
//               ),
//             ),
//           );
//         },
//         onClose: () => Navigator.pop(context),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final langProvider = context.watch<LanguageProvider>();
//     final String language = langProvider.language;
//     bool isRTL = langProvider.isRTL;
//     final String displayName = _getDisplayName();

//     // Build categories list from fetched Firebase data
//     final categories = _categoriesData.entries.map((e) {
//       final data = Map<String, dynamic>.from(e.value as Map);
//       int questionCount = data['questionCount'] ?? 0;

//       // If questionCount is 0, count from questions list
//       if (questionCount == 0) {
//         final rawQ = data['questions'];
//         if (rawQ is List) {
//           questionCount = rawQ.length;
//         } else if (rawQ is Map) {
//           questionCount = rawQ.length;
//         }
//       }

//       return {
//         'id': e.key,
//         'name': data['name'] ?? e.key,
//         'urduName': data['urduName'] ?? e.key,
//         'questionCount': questionCount,
//       };
//     }).toList();

//     return Directionality(
//       textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF5F5F5),
//         appBar: AppBar(
//           backgroundColor: const Color(0xFF075C4B),
//           elevation: 0,
//           toolbarHeight: 50,
//           title: Text(
//             displayName,
//             style: const TextStyle(color: Colors.white, fontSize: 18),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const LanguageSelectionScreen(),
//                   ),
//                   (route) => false,
//                 );
//               },
//               style: TextButton.styleFrom(
//                 foregroundColor: Colors.white,
//                 backgroundColor: Colors.red,
//                 padding: const EdgeInsets.symmetric(horizontal: 12),
//               ),
//               child: Text(langProvider.t('logout')),
//             ),
//           ],
//           bottom: PreferredSize(
//             preferredSize: const Size.fromHeight(4.0),
//             child: Container(color: Colors.black, height: 4.0),
//           ),
//         ),
//         body: _isLoading
//             ? const Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CircularProgressIndicator(color: Color(0xFF075C4B)),
//                     SizedBox(height: 16),
//                     Text('Loading categories...'),
//                   ],
//                 ),
//               )
//             : SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     // Welcome banner
//                     Container(
//                       width: double.infinity,
//                       color: Colors.black,
//                       padding: const EdgeInsets.symmetric(
//                         vertical: 12,
//                         horizontal: 16,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "${langProvider.t('welcome')} $displayName!",
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           Text(
//                             language == 'urdu'
//                                 ? 'اپنا ٹیسٹ منتخب کریں'
//                                 : 'Select your test',
//                             style: const TextStyle(
//                               color: Colors.white70,
//                               fontSize: 14,
//                             ),
//                           ),
//                           // Show offline notice if using fallback
//                           if (_error != null)
//                             Text(
//                               '⚠️ $_error',
//                               style: const TextStyle(
//                                 color: Colors.orange,
//                                 fontSize: 12,
//                               ),
//                             ),
//                         ],
//                       ),
//                     ),

//                     Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "${language == 'urdu' ? 'کل زمروں کی تعداد' : 'Total Categories'}: ${categories.length}",
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 14,
//                             ),
//                           ),
//                           const SizedBox(height: 16),

//                           categories.isEmpty
//                               ? Center(
//                                   child: Column(
//                                     children: [
//                                       const Icon(
//                                         Icons.category_outlined,
//                                         size: 60,
//                                         color: Colors.grey,
//                                       ),
//                                       const SizedBox(height: 12),
//                                       Text(
//                                         language == 'urdu'
//                                             ? 'کوئی زمرہ نہیں ملا'
//                                             : 'No categories found',
//                                         style: const TextStyle(
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 )
//                               : GridView.builder(
//                                   shrinkWrap: true,
//                                   physics: const NeverScrollableScrollPhysics(),
//                                   gridDelegate:
//                                       const SliverGridDelegateWithFixedCrossAxisCount(
//                                         crossAxisCount: 2,
//                                         crossAxisSpacing: 12,
//                                         mainAxisSpacing: 12,
//                                         childAspectRatio: 0.88,
//                                       ),
//                                   itemCount: categories.length,
//                                   itemBuilder: (context, index) {
//                                     final cat = categories[index];
//                                     final bool hasQuestions =
//                                         (cat['questionCount'] as int) > 0;

//                                     return Card(
//                                       elevation: 3,
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                       child: Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: Column(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceEvenly,
//                                           children: [
//                                             Container(
//                                               padding: const EdgeInsets.all(10),
//                                               decoration: BoxDecoration(
//                                                 color: const Color(
//                                                   0xFF075C4B,
//                                                 ).withOpacity(0.1),
//                                                 shape: BoxShape.circle,
//                                               ),
//                                               child: Text(
//                                                 _getIconForCategory(cat['id']),
//                                                 style: const TextStyle(
//                                                   fontSize: 26,
//                                                 ),
//                                               ),
//                                             ),
//                                             FittedBox(
//                                               fit: BoxFit.scaleDown,
//                                               child: Text(
//                                                 language == 'urdu'
//                                                     ? cat['urduName']
//                                                     : cat['name'],
//                                                 style: const TextStyle(
//                                                   fontWeight: FontWeight.bold,
//                                                   fontSize: 13,
//                                                 ),
//                                                 textAlign: TextAlign.center,
//                                               ),
//                                             ),
//                                             Text(
//                                               "${language == 'urdu' ? 'سوالات' : 'Questions'}: ${cat['questionCount']}",
//                                               style: const TextStyle(
//                                                 fontSize: 11,
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                             SizedBox(
//                                               width: double.infinity,
//                                               height: 32,
//                                               child: ElevatedButton(
//                                                 onPressed: hasQuestions
//                                                     ? () => handleStartTest(
//                                                         cat['id'],
//                                                         language,
//                                                       )
//                                                     : null,
//                                                 style: ElevatedButton.styleFrom(
//                                                   backgroundColor: const Color(
//                                                     0xFF075C4B,
//                                                   ),
//                                                   foregroundColor: Colors.white,
//                                                   disabledBackgroundColor:
//                                                       Colors.grey,
//                                                   shape: RoundedRectangleBorder(
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                           6,
//                                                         ),
//                                                   ),
//                                                   padding: EdgeInsets.zero,
//                                                 ),
//                                                 child: Text(
//                                                   language == 'english'
//                                                       ? 'Start'
//                                                       : 'شروع کریں',
//                                                   style: const TextStyle(
//                                                     fontSize: 11,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     );
//                                   },
//                                 ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:training_app/context/language_provider.dart';
import 'package:training_app/screens/manual_guide.dart';
import 'package:training_app/screens/test_screen.dart';
import 'package:training_app/screens/language_selection_screen.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:training_app/screens/data/all_categories.dart';

class DashboardScreen extends StatefulWidget {
  final Map<String, dynamic> user;
  final VoidCallback onLogout;
  final Map<String, dynamic> allCategoriesData; // kept for compatibility

  const DashboardScreen({
    super.key,
    required this.user,
    required this.onLogout,
    required this.allCategoriesData,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Map<String, dynamic> _categoriesData = {};
  Map<String, dynamic> _assignedTests = {};
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchAndSyncCategories();
    _fetchAssignedTests();
  }

  /// Fetches categories from Firebase, then syncs any NEW local categories
  /// that are missing from Firebase (does NOT overwrite existing ones).
  Future<void> _fetchAndSyncCategories() async {
    try {
      final ref = FirebaseDatabase.instance.ref('categories');
      final snapshot = await ref.get();

      Map<String, dynamic> firebaseData = {};

      if (snapshot.exists && snapshot.value != null) {
        firebaseData = Map<String, dynamic>.from(snapshot.value as Map);
      }

      // Find categories that exist locally but are missing from Firebase
      final localData = ALL_CATEGORIES_DATA;
      final missingKeys = localData.keys
          .where((key) => !firebaseData.containsKey(key))
          .toList();

      // Upload only the missing categories to Firebase
      if (missingKeys.isNotEmpty) {
        for (final categoryId in missingKeys) {
          final categoryData = Map<String, dynamic>.from(
            localData[categoryId] as Map,
          );

          final List rawQuestions = categoryData['questions'] as List? ?? [];

          final List<Map<String, dynamic>> cleanQuestions = rawQuestions.map((
            q,
          ) {
            final qMap = Map<String, dynamic>.from(q as Map);
            return {
              'id': qMap['id'],
              'text': qMap['text'] ?? '',
              'englishText': qMap['englishText'] ?? '',
              'options': List<String>.from(qMap['options'] as List? ?? []),
              'englishOptions': List<String>.from(
                qMap['englishOptions'] as List? ?? [],
              ),
              'correctAnswer': qMap['correctAnswer'],
            };
          }).toList();

          final cleanCategory = {
            'name': categoryData['name'] ?? categoryId,
            'urduName': categoryData['urduName'] ?? categoryId,
            'questionCount': cleanQuestions.length,
            'questions': cleanQuestions,
          };

          await ref.child(categoryId).set(cleanCategory);
          firebaseData[categoryId] = cleanCategory;
        }
      }

      setState(() {
        _categoriesData = firebaseData.isNotEmpty ? firebaseData : localData;
        _isLoading = false;
      });
    } catch (e) {
      // Fallback to local data on error
      setState(() {
        _categoriesData = widget.allCategoriesData;
        _isLoading = false;
        _error = 'Using offline data';
      });
    }
  }

  /// Fetches assigned tests for the current user and filters to only show pending ones
  Future<void> _fetchAssignedTests() async {
    try {
      final userId = widget.user['uid'] ?? widget.user['id'];
      if (userId == null) {
        print('❌ No user ID found for fetching assigned tests');
        return;
      }

      print('🔍 Fetching assigned tests for user: $userId');
      final assignedRef = FirebaseDatabase.instance.ref('users/$userId/assignedTests');
      final snapshot = await assignedRef.get();

      if (snapshot.exists && snapshot.value != null) {
        final allAssigned = Map<String, dynamic>.from(snapshot.value as Map);
        print('📊 Raw assigned tests data: $allAssigned');

        // Filter to only show tests with status 'pending'
        final pendingTests = <String, dynamic>{};
        allAssigned.forEach((key, value) {
          if (value is Map) {
            final status = value['status'] ?? 'pending';
            if (status == 'pending') {
              pendingTests[key] = value;
              print('✅ Pending test found: $key');
            } else {
              print('ℹ️ Skipping completed test: $key (status: $status)');
            }
          } else {
            // If no status field, assume it's pending (for backward compatibility)
            pendingTests[key] = value;
            print('⚠️ Test without status field: $key');
          }
        });

        setState(() {
          _assignedTests = pendingTests;
        });
        print('📊 Final pending tests count: ${pendingTests.length}');
      } else {
        print('ℹ️ No assigned tests found for user');
        setState(() {
          _assignedTests = {};
        });
      }
    } catch (e) {
      print('❌ Error fetching assigned tests: $e');
      setState(() {
        _assignedTests = {};
      });
    }
  }

  String _getDisplayName() {
    String rawName =
        widget.user['name'] ??
        widget.user['display_name'] ??
        widget.user['email'] ??
        'User';
    if (rawName.contains('@')) {
      return rawName.split('@')[0];
    }
    return rawName;
  }

  String _getIconForCategory(String categoryId) {
    switch (categoryId) {
      case 'salesman':
        return '💼';
      case 'warehouse':
        return '📦';
      case 'manufacturing':
        return '🏭';
      case 'workshop':
        return '🔧';
      case 'heavyDriver':
        return '🚚';
      case 'concreteMixer':
        return '🧱';
      case 'tailor':
        return '🧵';
      case 'kitchen':
        return '👨‍🍳';
      case 'construction':
        return '👷';
      case 'loading':
        return '📦';
      case 'painter':
        return '🎨';
      case 'ecce':
        return '👶';
      case 'autocad':
        return '💻';
      case 'plumber':
        return '🔧';
      case 'gasStation':
        return '⛽';
      case 'ict':
        return '📱';
      case 'fireWatcher':
        return '🔥';
      case 'garden':
        return '🌿';
      case 'parkingWorker':
        return '🅿️';
      case 'taxiDriver':
        return '🚕';
      case 'truckDriver':
        return '🚛';
        case 'scaffolding':
         return '🏗️';
  case 'scaffoldingViva':
    return '🏗️';
    case 'electricalMaintenance':
  return '⚡';
      default:
        return '📋';
    }
  }

  void handleStartTest(String categoryId, String currentLang) {
    final category = _categoriesData[categoryId];

    if (category == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            currentLang == 'english' ? 'Category not found' : 'زمرہ نہیں ملا',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Safely get questions as list
    List questions = [];
    final rawQ = category['questions'];
    if (rawQ is List) {
      questions = rawQ;
    } else if (rawQ is Map) {
      questions = rawQ.values.toList();
    }

    if (questions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            currentLang == 'english'
                ? 'No questions available'
                : 'سوالات دستیاب نہیں ہیں',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Get assignmentId if this is an assigned test
    String? assignmentId;
    if (_assignedTests.containsKey(categoryId)) {
      final assignmentData = _assignedTests[categoryId];
      if (assignmentData is Map) {
        assignmentId = assignmentData['assignmentId'] ??
            assignmentData['id'] ??
            categoryId;
      }
    }

    if (categoryId == 'parkingWorker') {
      _showManualGuide(categoryId, currentLang, category, assignmentId);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => UserTestScreen(
            categoryId: categoryId,
            categoryData: Map<String, dynamic>.from(category),
            language: currentLang,
            user: widget.user,
            assignmentId: assignmentId,
          ),
        ),
      ).then((result) {
        print('🔄 Returning from test screen, refreshing assigned tests');
        _fetchAssignedTests();
      });
    }
  }

  void _showManualGuide(
    String categoryId,
    String currentLang,
    dynamic category,
    String? assignmentId,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => ManualGuideDialog(
        language: currentLang,
        onStartTest: () {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UserTestScreen(
                categoryId: categoryId,
                categoryData: Map<String, dynamic>.from(category),
                language: currentLang,
                user: widget.user,
                assignmentId: assignmentId,
              ),
            ),
          ).then((result) {
            print('🔄 Returning from test screen, refreshing assigned tests');
            _fetchAssignedTests();
          });
        },
        onClose: () => Navigator.pop(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final langProvider = context.watch<LanguageProvider>();
    final String language = langProvider.language;
    bool isRTL = langProvider.isRTL;
    final String displayName = _getDisplayName();

    // Build categories list from fetched Firebase data
    final allCategories = _categoriesData.entries.map((e) {
      final data = Map<String, dynamic>.from(e.value as Map);
      int questionCount = data['questionCount'] ?? 0;

      // If questionCount is 0, count from questions list
      if (questionCount == 0) {
        final rawQ = data['questions'];
        if (rawQ is List) {
          questionCount = rawQ.length;
        } else if (rawQ is Map) {
          questionCount = rawQ.length;
        }
      }

      return {
        'id': e.key,
        'name': data['name'] ?? e.key,
        'urduName': data['urduName'] ?? e.key,
        'questionCount': questionCount,
      };
    }).toList();

    // Filter categories based on assigned tests
    // If user has assigned tests, show only those categories with pending status
    // Otherwise show all categories
    List<Map<String, dynamic>> categoriesToShow;

    if (_assignedTests.isNotEmpty) {
      // User has assigned tests - show only assigned categories that are still pending
      categoriesToShow = allCategories
          .where((cat) => _assignedTests.containsKey(cat['id']))
          .toList();
      print('📊 Showing ${categoriesToShow.length} pending test categories');
    } else {
      // No assigned tests - show all categories
      categoriesToShow = allCategories;
      print('📊 Showing all ${categoriesToShow.length} categories');
    }

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          backgroundColor: const Color(0xFF075C4B),
          elevation: 0,
          toolbarHeight: 50,
          title: Text(
            displayName,
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LanguageSelectionScreen(),
                  ),
                  (route) => false,
                );
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              child: Text(langProvider.t('logout')),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(4.0),
            child: Container(color: Colors.black, height: 4.0),
          ),
        ),
        body: _isLoading
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Color(0xFF075C4B)),
                    SizedBox(height: 16),
                    Text('Loading categories...'),
                  ],
                ),
              )
            : RefreshIndicator(
                onRefresh: _fetchAssignedTests,
                color: primaryGreen,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      // Welcome banner
                      Container(
                        width: double.infinity,
                        color: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 16,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${langProvider.t('welcome')} $displayName!",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              language == 'urdu'
                                  ? 'اپنا ٹیسٹ منتخب کریں'
                                  : 'Select your test',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            // Show offline notice if using fallback
                            if (_error != null)
                              Text(
                                '⚠️ $_error',
                                style: const TextStyle(
                                  color: Colors.orange,
                                  fontSize: 12,
                                ),
                              ),
                            // Show assigned tests notice (only for pending tests)
                            if (_assignedTests.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  language == 'urdu'
                                      ? 'آپ کو ${_assignedTests.length} ٹیسٹ تفویض کیے گئے ہیں'
                                      : 'You have ${_assignedTests.length} assigned test(s)',
                                  style: const TextStyle(
                                    color: Colors.greenAccent,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _assignedTests.isNotEmpty
                                  ? (language == 'urdu'
                                      ? 'آپ کے زیر التواء ٹیسٹ'
                                      : 'Your Pending Tests')
                                  : (language == 'urdu'
                                      ? 'تمام زمرے'
                                      : 'All Categories'),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "${language == 'urdu' ? 'کل تعداد' : 'Total'}: ${categoriesToShow.length}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 16),

                            categoriesToShow.isEmpty
                                ? Center(
                                    child: Column(
                                      children: [
                                        const Icon(
                                          Icons.category_outlined,
                                          size: 60,
                                          color: Colors.grey,
                                        ),
                                        const SizedBox(height: 12),
                                        Text(
                                          language == 'urdu'
                                              ? (_assignedTests.isNotEmpty
                                                  ? 'کوئی زیر التواء ٹیسٹ نہیں ملا'
                                                  : 'کوئی زمرہ نہیں ملا')
                                              : (_assignedTests.isNotEmpty
                                                  ? 'No pending tests found'
                                                  : 'No categories found'),
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : GridView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          crossAxisSpacing: 12,
                                          mainAxisSpacing: 12,
                                          childAspectRatio: 0.88,
                                        ),
                                    itemCount: categoriesToShow.length,
                                    itemBuilder: (context, index) {
                                      final cat = categoriesToShow[index];
                                      final bool hasQuestions =
                                          (cat['questionCount'] as int) > 0;
                                      final bool isAssigned =
                                          _assignedTests.containsKey(cat['id']);

                                      return Card(
                                        elevation: 3,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Stack(
                                            children: [
                                              Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          10,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xFF075C4B,
                                                      ).withOpacity(0.1),
                                                      shape: BoxShape.circle,
                                                    ),
                                                    child: Text(
                                                      _getIconForCategory(
                                                        cat['id'],
                                                      ),
                                                      style: const TextStyle(
                                                        fontSize: 26,
                                                      ),
                                                    ),
                                                  ),
                                                  FittedBox(
                                                    fit: BoxFit.scaleDown,
                                                    child: Text(
                                                      language == 'urdu'
                                                          ? cat['urduName']
                                                          : cat['name'],
                                                      style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 13,
                                                      ),
                                                      textAlign:
                                                          TextAlign.center,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${language == 'urdu' ? 'سوالات' : 'Questions'}: ${cat['questionCount']}",
                                                    style: const TextStyle(
                                                      fontSize: 11,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: double.infinity,
                                                    height: 32,
                                                    child: ElevatedButton(
                                                      onPressed: hasQuestions
                                                          ? () =>
                                                              handleStartTest(
                                                                cat['id'],
                                                                language,
                                                              )
                                                          : null,
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                            backgroundColor:
                                                                const Color(
                                                                  0xFF075C4B,
                                                                ),
                                                            foregroundColor:
                                                                Colors.white,
                                                            disabledBackgroundColor:
                                                                Colors.grey,
                                                            shape:
                                                                RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                            6,
                                                                          ),
                                                                ),
                                                            padding:
                                                                EdgeInsets.zero,
                                                          ),
                                                      child: Text(
                                                        language == 'english'
                                                            ? 'Start'
                                                            : 'شروع کریں',
                                                        style: const TextStyle(
                                                          fontSize: 11,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (isAssigned)
                                                Positioned(
                                                  top: 0,
                                                  right: 0,
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 6,
                                                          vertical: 2,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: Colors.orange,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                    child: Text(
                                                      language == 'urdu'
                                                          ? 'واجب'
                                                          : 'Assigned',
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 8,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

// Add this at the bottom of the file
const Color primaryGreen = Color(0xFF075C4B);