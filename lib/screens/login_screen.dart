
// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:training_app/screens/dashboard_screen.dart';
// import 'package:training_app/utils/data_storage.dart';

// class LoginScreen extends StatefulWidget {
//   final Function(Map<String, dynamic>) onLogin;

//   const LoginScreen({super.key, required this.onLogin});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   String _error = '';

//   @override
//   void initState() {
//     super.initState();
//     _checkAutoLogin();
//   }

//   Future<void> _checkAutoLogin() async {
//     final prefs = await SharedPreferences.getInstance();
//     final String? savedUser = prefs.getString('user');

//     if (savedUser != null && mounted) {
//       final userMap = jsonDecode(savedUser);
//       _navigateToDashboard(userMap);
//     }
//   }

//   void _navigateToDashboard(Map<String, dynamic> userMap) {
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (context) =>
//             DashboardScreen(userMap: userMap, onLogout: _handleLogout),
//       ),
//     );
//   }

//   void _handleLogout() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('user');
//     await prefs.setBool('isLoggedIn', false);

//     if (mounted) {
//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(
//           builder: (context) => LoginScreen(onLogin: widget.onLogin),
//         ),
//         (route) => false,
//       );
//     }
//   }

//   Future<void> _handleSubmit() async {
//     setState(() => _error = '');

//     final email = _emailController.text.trim();
//     final password = _passwordController.text.trim();

//     if (email.isEmpty || password.isEmpty) {
//       setState(() {
//         _error = 'Please fill all fields';
//       });
//       return;
//     }

//     final users = await dataStorage.getAllUsers();

//     try {
//       final userMap = users.firstWhere(
//         (u) =>
//             u['email'].toString().trim() == email &&
//             u['password'].toString().trim() == password,
//       );

//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString('user', jsonEncode(userMap));
//       await prefs.setBool('isLoggedIn', true);

//       widget.onLogin(userMap);
//       _navigateToDashboard(userMap);
//     } catch (e) {
//       setState(() {
//         _error = 'Invalid email or password';
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24.0),
//           child: Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Container(
//               constraints: const BoxConstraints(maxWidth: 400),
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     width: 80,
//                     height: 80,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.grey[200],
//                     ),
//                     child: const Icon(
//                       Icons.account_circle,
//                       size: 60,
//                       color: Colors.grey,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   const Text(
//                     "Login",
//                     style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 30),
//                   TextField(
//                     controller: _emailController,
//                     keyboardType: TextInputType.emailAddress,
//                     decoration: InputDecoration(
//                       labelText: "Email",
//                       hintText: "example@gmail.com",
//                       prefixIcon: const Icon(Icons.email_outlined),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   TextField(
//                     controller: _passwordController,
//                     obscureText: true,
//                     decoration: InputDecoration(
//                       labelText: "Password",
//                       hintText: "••••••••",
//                       prefixIcon: const Icon(Icons.lock_outline),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     onSubmitted: (_) => _handleSubmit(),
//                   ),
//                   if (_error.isNotEmpty) ...[
//                     const SizedBox(height: 10),
//                     Text(
//                       _error,
//                       style: const TextStyle(color: Colors.red, fontSize: 14),
//                     ),
//                   ],
//                   const SizedBox(height: 30),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: _handleSubmit,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF3F8858),
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: const Text(
//                         "Login",
//                         style: TextStyle(fontSize: 16),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:training_app/context/language_provider.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:training_app/screens/dashboard_screen.dart';
// import 'package:training_app/screens/data/all_categories.dart';
// import 'package:training_app/utils/data_storage.dart';

// class LoginScreen extends StatefulWidget {
//   final Function(Map<String, dynamic>) onLogin;

//   const LoginScreen({super.key, required this.onLogin});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   String _errorKey = ''; // Store the translation key instead of hardcoded string
//   bool _isLoading = false;

//   @override
//   void initState() {
//     super.initState();
//     _checkAutoLogin();
//   }

//   Future<void> _checkAutoLogin() async {
//     final prefs = await SharedPreferences.getInstance();
//     final String? savedUser = prefs.getString('user');
//     final bool? isLoggedIn = prefs.getBool('isLoggedIn');

//     if (savedUser != null && isLoggedIn == true && mounted) {
//       final userMap = jsonDecode(savedUser);
//       _navigateToDashboard(userMap);
//     }
//   }

//   void _navigateToDashboard(Map<String, dynamic> userMap) {
//     if (!mounted) return;
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (context) => DashboardScreen(
//           user: userMap,
//           allCategoriesData: ALL_CATEGORIES_DATA,
//           onLogout: _handleLogout,
//         ),
//       ),
//     );
//   }

//   void _handleLogout() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('user');
//     await prefs.setBool('isLoggedIn', false);

//     if (mounted) {
//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(
//           builder: (context) => LoginScreen(onLogin: widget.onLogin),
//         ),
//         (route) => false,
//       );
//     }
//   }

//   Future<void> _handleSubmit() async {
//     FocusScope.of(context).unfocus();

//     setState(() {
//       _errorKey = '';
//       _isLoading = true;
//     });

//     final email = _emailController.text.trim();
//     final password = _passwordController.text.trim();

//     if (email.isEmpty || password.isEmpty) {
//       setState(() {
//         _errorKey = 'fillAllFields'; // Use key from your JSON/Map
//         _isLoading = false;
//       });
//       return;
//     }

//     try {
//       final users = await dataStorage.getAllUsers();

//       final userMap = users.firstWhere(
//         (u) =>
//             u['email'].toString().trim() == email &&
//             u['password'].toString().trim() == password,
//       );

//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString('user', jsonEncode(userMap));
//       await prefs.setBool('isLoggedIn', true);

//       if (!mounted) return;

//       widget.onLogin(userMap);
//       _navigateToDashboard(userMap);
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _errorKey = 'invalidCredentials'; // Use key from your JSON/Map
//         _isLoading = false;
//       });
//     }
//   }

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     // 1. Listen to the LanguageProvider
//     final lang = context.watch<LanguageProvider>();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24.0),
//           child: Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Container(
//               constraints: const BoxConstraints(maxWidth: 400),
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // --- LOGO ---
//                   Container(
//                     width: 100,
//                     height: 100,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.white,
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.05),
//                           blurRadius: 10,
//                           spreadRadius: 2,
//                         ),
//                       ],
//                     ),
//                     child: ClipOval(
//                       child: Image.asset(
//                         'assets/images/logo.jpeg',
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return const Icon(
//                             Icons.account_circle,
//                             size: 80,
//                             color: Colors.grey,
//                           );
//                         },
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   // 2. Dynamic Title
//                   Text(
//                     lang.t('login'), 
//                     style: const TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),

//                   const SizedBox(height: 30),

//                   // EMAIL FIELD
//                   TextField(
//                     controller: _emailController,
//                     keyboardType: TextInputType.emailAddress,
//                     enabled: !_isLoading,
//                     decoration: InputDecoration(
//                       labelText: lang.t('email'), // 3. Dynamic Label
//                       hintText: lang.t('emailHint'), // 4. Dynamic Hint
//                       prefixIcon: const Icon(Icons.email_outlined),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 16),

//                   // PASSWORD FIELD
//                   TextField(
//                     controller: _passwordController,
//                     obscureText: true,
//                     enabled: !_isLoading,
//                     decoration: InputDecoration(
//                       labelText: lang.t('password'), // 5. Dynamic Label
//                       hintText: lang.t('passwordHint'), // 6. Dynamic Hint
//                       prefixIcon: const Icon(Icons.lock_outline),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     onSubmitted: (_) => _handleSubmit(),
//                   ),

//                   // 7. Dynamic Error Messaging
//                   if (_errorKey.isNotEmpty) ...[
//                     const SizedBox(height: 10),
//                     Text(
//                       lang.t(_errorKey),
//                       style: const TextStyle(color: Colors.red, fontSize: 14),
//                     ),
//                   ],

//                   const SizedBox(height: 30),

//                   // LOGIN BUTTON
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: _isLoading ? null : _handleSubmit,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF3F8858),
//                         foregroundColor: Colors.white,
//                         disabledBackgroundColor: Colors.grey,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                       ),
//                       child: _isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : Text(
//                               lang.t('loginButton'), // 8. Dynamic Button Text
//                               style: const TextStyle(fontSize: 16),
//                             ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';

// // Your Project Imports
// import 'package:training_app/context/language_provider.dart';
// import 'package:training_app/screens/dashboard_screen.dart';
// import 'package:training_app/screens/data/all_categories.dart';
// import 'package:training_app/utils/data_storage.dart';
// import 'package:training_app/screens/admin/admin_dashboard.dart';

// class LoginScreen extends StatefulWidget {
//   final Function(Map<String, dynamic>) onLogin;

//   const LoginScreen({super.key, required this.onLogin});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   String _errorKey = '';
//   bool _isLoading = false;
//   bool _isAdminLogin = false;

//   @override
//   void initState() {
//     super.initState();
//     _checkAutoLogin();
//   }

//   Future<void> _checkAutoLogin() async {
//     final prefs = await SharedPreferences.getInstance();
//     final String? savedUser = prefs.getString('user');
//     final bool? isLoggedIn = prefs.getBool('isLoggedIn');
//     final bool? isAdmin = prefs.getBool('isAdmin');

//     if (savedUser != null && isLoggedIn == true && mounted) {
//       final userMap = jsonDecode(savedUser);
//       if (isAdmin == true) {
//         _navigateToAdminDashboard(userMap);
//       } else {
//         _navigateToDashboard(userMap);
//       }
//     }
//   }

//   void _navigateToDashboard(Map<String, dynamic> userMap) {
//     if (!mounted) return;
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (context) => DashboardScreen(
//           user: userMap,
//           allCategoriesData: ALL_CATEGORIES_DATA,
//           onLogout: _handleLogout,
//           isAdmin: false,
//         ),
//       ),
//     );
//   }

//   void _navigateToAdminDashboard(Map<String, dynamic> adminMap) {
//     if (!mounted) return;
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (context) => AdminDashboardScreen(
//           user: adminMap, 
//           onLogout: _handleLogout,
//           allCategoriesData: ALL_CATEGORIES_DATA,
//         ),
//       ),
//     );
//   }

//   void _handleLogout() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.clear();

//     if (mounted) {
//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(
//           builder: (context) => LoginScreen(onLogin: widget.onLogin),
//         ),
//         (route) => false,
//       );
//     }
//   }

//   Future<void> _handleSubmit() async {
//     FocusScope.of(context).unfocus();

//     setState(() {
//       _errorKey = '';
//       _isLoading = true;
//     });

//     final email = _emailController.text.trim();
//     final password = _passwordController.text.trim();

//     if (email.isEmpty || password.isEmpty) {
//       setState(() {
//         _errorKey = 'fillAllFields';
//         _isLoading = false;
//       });
//       return;
//     }

//     try {
//       Map<String, dynamic>? sessionUser;
//       bool authenticatedAsAdmin = false;

//       // 1. Get all users from your local data_storage
//       final users = await dataStorage.getAllUsers();
      
//       // 2. Search for the user matching email and password
//       final dbUser = users.firstWhere(
//         (u) => u['email'] == email && u['password'] == password,
//         orElse: () => null,
//       );

//       if (dbUser != null) {
//         sessionUser = Map<String, dynamic>.from(dbUser);
//         // Set admin flag if the role matches
//         authenticatedAsAdmin = (sessionUser['role'] == 'admin' || sessionUser['role'] == 'super_admin');
//       } 
//       // 3. Fallback for hardcoded admin list (if not in DB yet)
//       else if (_isAdminLogin) {
//         final List<Map<String, dynamic>> adminList = [
//           {
//             "id": 0,
//             "name": "Admin User",
//             "email": "admin123@gmail.com", // Matches your fixed data_storage.dart initial data
//             "password": "admin123",
//             "role": "admin",
//           },
//         ];

//         final foundHardcoded = adminList.firstWhere(
//           (a) => a['email'] == email && a['password'] == password,
//           orElse: () => {},
//         );

//         if (foundHardcoded.isNotEmpty) {
//           sessionUser = foundHardcoded;
//           authenticatedAsAdmin = true;
//         }
//       }

//       // Check if we found a user at all
//       if (sessionUser == null || sessionUser.isEmpty) {
//         throw Exception('Invalid Credentials');
//       }

//       // Save session to SharedPreferences
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString('user', jsonEncode(sessionUser));
//       await prefs.setBool('isLoggedIn', true);
//       await prefs.setBool('isAdmin', authenticatedAsAdmin);

//       if (!mounted) return;

//       widget.onLogin(sessionUser);
      
//       // Navigate based on the detected role
//       if (authenticatedAsAdmin) {
//         _navigateToAdminDashboard(sessionUser);
//       } else {
//         _navigateToDashboard(sessionUser);
//       }

//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         _errorKey = _isAdminLogin ? 'invalidAdminCredentials' : 'invalidCredentials';
//         _isLoading = false;
//       });
//     }
//   }

//   void _toggleLoginMode() {
//     setState(() {
//       _isAdminLogin = !_isAdminLogin;
//       _errorKey = '';
//       _emailController.clear();
//       _passwordController.clear();
//     });
//   }

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final lang = context.watch<LanguageProvider>();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24.0),
//           child: Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//             child: Container(
//               constraints: const BoxConstraints(maxWidth: 400),
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Hero(
//                     tag: 'appLogo',
//                     child: CircleAvatar(
//                       radius: 50,
//                       backgroundColor: Colors.white,
//                       child: ClipOval(
//                         child: Image.asset(
//                           'assets/images/logo.jpeg',
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) =>
//                               const Icon(Icons.account_circle, size: 80, color: Colors.grey),
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Text(
//                     _isAdminLogin ? 'Admin Portal' : lang.t('login'),
//                     style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 12),
//                   ActionChip(
//                     avatar: const Icon(Icons.swap_horiz, size: 16, color: Colors.white),
//                     label: Text(_isAdminLogin ? 'Switch to User' : 'Switch to Admin'),
//                     onPressed: _toggleLoginMode,
//                     backgroundColor: _isAdminLogin ? Colors.blue : const Color(0xFF3F8858),
//                     labelStyle: const TextStyle(color: Colors.white),
//                   ),
//                   const SizedBox(height: 25),
//                   TextField(
//                     controller: _emailController,
//                     keyboardType: TextInputType.emailAddress,
//                     enabled: !_isLoading,
//                     decoration: InputDecoration(
//                       labelText: lang.t('email'),
//                       prefixIcon: const Icon(Icons.email_outlined),
//                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   TextField(
//                     controller: _passwordController,
//                     obscureText: true,
//                     enabled: !_isLoading,
//                     decoration: InputDecoration(
//                       labelText: lang.t('password'),
//                       prefixIcon: const Icon(Icons.lock_outline),
//                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                     ),
//                     onSubmitted: (_) => _handleSubmit(),
//                   ),
//                   if (_errorKey.isNotEmpty) ...[
//                     const SizedBox(height: 10),
//                     Text(
//                       _errorKey == 'invalidAdminCredentials' ? 'Invalid admin credentials' : lang.t(_errorKey),
//                       style: const TextStyle(color: Colors.red, fontSize: 14),
//                     ),
//                   ],
//                   const SizedBox(height: 30),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: _isLoading ? null : _handleSubmit,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: _isAdminLogin ? Colors.blue : const Color(0xFF3F8858),
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                       ),
//                       child: _isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : Text(_isAdminLogin ? 'Login as Admin' : lang.t('loginButton')),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:training_app/context/language_provider.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:training_app/screens/dashboard_screen.dart';
// import 'package:training_app/screens/data/all_categories.dart';
// import 'package:training_app/utils/data_storage.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_database/firebase_database.dart';

// class LoginScreen extends StatefulWidget {
//   final Function(Map<String, dynamic>) onLogin;

//   const LoginScreen({super.key, required this.onLogin});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final DatabaseReference _dbRef = FirebaseDatabase.instance.ref();

//   String _error = '';
//   bool _isLoading = false;
//   bool _obscurePassword = true;

//   @override
//   void initState() {
//     super.initState();
//     _checkExistingSession();
//   }

//   /// 🔹 FIXED: Check only SharedPreferences for existing session
//   Future<void> _checkExistingSession() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

//       if (isLoggedIn) {
//         final userJson = prefs.getString('user');
//         if (userJson != null && mounted) {
//           final userMap = jsonDecode(userJson) as Map<String, dynamic>;
//           widget.onLogin(userMap);
//           _navigateToDashboard(userMap);
//         }
//       }
//       // Else: show login screen normally
//     } catch (e) {
//       print('Session check error: $e');
//     }
//   }

//   Future<void> _loadUserFromFirebase(String userId) async {
//     try {
//       final userSnapshot = await _dbRef.child('users').child(userId).get();
//       if (userSnapshot.exists && userSnapshot.value != null) {
//         final userMap = Map<String, dynamic>.from(userSnapshot.value as Map);

//         await _dbRef.child('users').child(userId).update({
//           'lastActive': DateTime.now().toIso8601String(),
//           'isOnline': true,
//         });

//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('user', jsonEncode(userMap));
//         await prefs.setBool('isLoggedIn', true);

//         if (mounted) {
//           widget.onLogin(userMap);
//           _navigateToDashboard(userMap);
//         }
//       }
//     } catch (e) {
//       print('Error loading from Firebase: $e');
//     }
//   }

//   void _navigateToDashboard(Map<String, dynamic> userMap) {
//     if (!mounted) return;
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (context) => DashboardScreen(
//           user: userMap,
//           allCategoriesData: ALL_CATEGORIES_DATA,
//           onLogout: _handleLogout,
//         ),
//       ),
//     );
//   }

//   /// 🔹 FIXED: Clear Firebase and SharedPreferences completely on logout
//   Future<void> _handleLogout() async {
//     try {
//       await _auth.signOut();
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.remove('user');
//       await prefs.remove('isLoggedIn');
//     } catch (e) {
//       print('Logout error: $e');
//     }

//     if (mounted) {
//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(builder: (context) => LoginScreen(onLogin: widget.onLogin)),
//         (route) => false,
//       );
//     }
//   }

//   // --- FIXED SUBMIT LOGIC ---
//   Future<void> _handleSubmit() async {
//     FocusScope.of(context).unfocus();

//     final email = _emailController.text.trim();
//     final password = _passwordController.text.trim();

//     // 1. VALIDATION: Stop immediately if fields are empty
//     if (email.isEmpty || password.isEmpty) {
//       setState(() {
//         _error = 'Please enter both email and password';
//         _isLoading = false;
//       });
//       return;
//     }

//     setState(() {
//       _error = '';
//       _isLoading = true;
//     });

//     try {
//       // 2. Try Firebase Login
//       await _loginWithFirebase(email, password);
//     } catch (e) {
//       print("Firebase login failed: $e");
//       try {
//         // 3. Fallback to Local Storage only if Firebase fails
//         await _loginWithLocalStorage(email, password);
//       } catch (localError) {
//         if (!mounted) return;
//         setState(() {
//           _error = localError.toString().replaceAll('Exception:', '');
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   Future<void> _loginWithFirebase(String email, String password) async {
//     final UserCredential userCredential = await _auth.signInWithEmailAndPassword(
//       email: email,
//       password: password,
//     );

//     final User? user = userCredential.user;
//     if (user == null) throw Exception('User authentication failed');

//     final userRef = _dbRef.child('users').child(user.uid);
//     final snapshot = await userRef.get();

//     Map<String, dynamic> userMap;
//     if (snapshot.exists && snapshot.value != null) {
//       userMap = Map<String, dynamic>.from(snapshot.value as Map);
//       await userRef.update({
//         'lastActive': DateTime.now().toIso8601String(),
//         'isOnline': true,
//       });
//     } else {
//       userMap = {
//         'uid': user.uid,
//         'email': user.email,
//         'display_name': user.displayName ?? email.split('@')[0],
//         'role': 'user',
//         'isOnline': true,
//       };
//       await userRef.set(userMap);
//     }

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('user', jsonEncode(userMap));
//     await prefs.setBool('isLoggedIn', true);

//     if (mounted) {
//       widget.onLogin(userMap);
//       _navigateToDashboard(userMap);
//     }
//   }

//   Future<void> _loginWithLocalStorage(String email, String password) async {
//     final dataStorage = DataStorage();
//     final users = await dataStorage.getAllUsers();

//     Map<String, dynamic>? userMap;
//     for (var user in users) {
//       if (user['email']?.toString().trim() == email &&
//           user['password']?.toString().trim() == password) {
//         userMap = Map<String, dynamic>.from(user);
//         break;
//       }
//     }

//     if (userMap == null) {
//       throw Exception('Invalid email or password');
//     }

//     await _migrateLocalUserToFirebase(userMap, password);

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('user', jsonEncode(userMap));
//     await prefs.setBool('isLoggedIn', true);

//     if (mounted) {
//       widget.onLogin(userMap);
//       _navigateToDashboard(userMap);
//     }
//   }

//   Future<void> _migrateLocalUserToFirebase(Map<String, dynamic> localUser, String password) async {
//     try {
//       final email = localUser['email']?.toString().trim();
//       if (email == null) return;

//       final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );

//       final userId = userCredential.user!.uid;
//       final firebaseUserData = {
//         'uid': userId,
//         'email': email,
//         'display_name': localUser['display_name'] ?? email.split('@')[0],
//         'role': localUser['role'] ?? 'user',
//         'isOnline': true,
//       };

//       await _dbRef.child('users').child(userId).set(firebaseUserData);
//     } catch (e) {
//       print('Migration skipped: $e');
//     }
//   }

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final lang = context.watch<LanguageProvider>();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24.0),
//           child: Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//             child: Container(
//               constraints: const BoxConstraints(maxWidth: 400),
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Logo
//                   Container(
//                     width: 100,
//                     height: 100,
//                     decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
//                     child: ClipOval(
//                       child: Image.asset(
//                         'assets/images/logo.jpeg',
//                         fit: BoxFit.cover,
//                         errorBuilder: (c, e, s) =>
//                             const Icon(Icons.account_circle, size: 80, color: Colors.grey),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Text(lang.t('login') ?? 'Login',
//                       style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 30),
//                   TextField(
//                     controller: _emailController,
//                     keyboardType: TextInputType.emailAddress,
//                     enabled: !_isLoading,
//                     decoration: InputDecoration(
//                       labelText: lang.t('email') ?? 'Email',
//                       prefixIcon: const Icon(Icons.email_outlined),
//                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   TextField(
//                     controller: _passwordController,
//                     obscureText: _obscurePassword,
//                     enabled: !_isLoading,
//                     decoration: InputDecoration(
//                       labelText: lang.t('password') ?? 'Password',
//                       prefixIcon: const Icon(Icons.lock_outline),
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                             _obscurePassword ? Icons.visibility : Icons.visibility_off),
//                         onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
//                       ),
//                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                     ),
//                     onSubmitted: (_) => _handleSubmit(),
//                   ),
//                   if (_error.isNotEmpty) ...[
//                     const SizedBox(height: 10),
//                     Text(_error,
//                         style: const TextStyle(color: Colors.red, fontSize: 14),
//                         textAlign: TextAlign.center),
//                   ],
//                   const SizedBox(height: 30),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: _isLoading ? null : _handleSubmit,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF3F8858),
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                       ),
//                       child: _isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : Text(lang.t('loginButton') ?? 'Login'),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:training_app/context/language_provider.dart';
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:training_app/screens/dashboard_screen.dart';
// import 'package:training_app/screens/data/all_categories.dart';
// import 'package:training_app/utils/data_storage.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_database/firebase_database.dart';

// class LoginScreen extends StatefulWidget {
//   final Function(Map<String, dynamic>) onLogin;

//   const LoginScreen({super.key, required this.onLogin});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final DatabaseReference _dbRef = FirebaseDatabase.instance.ref();

//   String _error = '';
//   bool _isLoading = false;
//   bool _obscurePassword = true;

//   // 🔥 REMOVED _checkExistingSession() - NO AUTO-LOGIN!

//   Future<void> _loadUserFromFirebase(String userId) async {
//     try {
//       final userSnapshot = await _dbRef.child('users').child(userId).get();
//       if (userSnapshot.exists && userSnapshot.value != null) {
//         final userMap = Map<String, dynamic>.from(userSnapshot.value as Map);

//         await _dbRef.child('users').child(userId).update({
//           'lastActive': DateTime.now().toIso8601String(),
//           'isOnline': true,
//         });

//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('user', jsonEncode(userMap));
//         await prefs.setBool('isLoggedIn', true);

//         if (mounted) {
//           widget.onLogin(userMap);
//           _navigateToDashboard(userMap);
//         }
//       }
//     } catch (e) {
//       print('Error loading from Firebase: $e');
//     }
//   }

//   void _navigateToDashboard(Map<String, dynamic> userMap) {
//     if (!mounted) return;
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (context) => DashboardScreen(
//           user: userMap,
//           allCategoriesData: ALL_CATEGORIES_DATA,
//           onLogout: _handleLogout,
//         ),
//       ),
//     );
//   }

//   Future<void> _handleLogout() async {
//     try {
//       await _auth.signOut();
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.remove('user');
//       await prefs.remove('isLoggedIn');
//     } catch (e) {
//       print('Logout error: $e');
//     }

//     if (mounted) {
//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(builder: (context) => LoginScreen(onLogin: widget.onLogin)),
//         (route) => false,
//       );
//     }
//   }

//   Future<void> _handleSubmit() async {
//     FocusScope.of(context).unfocus();

//     final email = _emailController.text.trim();
//     final password = _passwordController.text.trim();

//     if (email.isEmpty || password.isEmpty) {
//       setState(() {
//         _error = 'Please enter both email and password';
//         _isLoading = false;
//       });
//       return;
//     }

//     setState(() {
//       _error = '';
//       _isLoading = true;
//     });

//     try {
//       await _loginWithFirebase(email, password);
//     } catch (e) {
//       print("Firebase login failed: $e");
//       try {
//         await _loginWithLocalStorage(email, password);
//       } catch (localError) {
//         if (!mounted) return;
//         setState(() {
//           _error = localError.toString().replaceAll('Exception:', '');
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   Future<void> _loginWithFirebase(String email, String password) async {
//     final UserCredential userCredential = await _auth.signInWithEmailAndPassword(
//       email: email,
//       password: password,
//     );

//     final User? user = userCredential.user;
//     if (user == null) throw Exception('User authentication failed');

//     final userRef = _dbRef.child('users').child(user.uid);
//     final snapshot = await userRef.get();

//     Map<String, dynamic> userMap;
//     if (snapshot.exists && snapshot.value != null) {
//       userMap = Map<String, dynamic>.from(snapshot.value as Map);
//       await userRef.update({
//         'lastActive': DateTime.now().toIso8601String(),
//         'isOnline': true,
//       });
//     } else {
//       userMap = {
//         'uid': user.uid,
//         'email': user.email,
//         'display_name': user.displayName ?? email.split('@')[0],
//         'role': 'user',
//         'isOnline': true,
//       };
//       await userRef.set(userMap);
//     }

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('user', jsonEncode(userMap));
//     await prefs.setBool('isLoggedIn', true);

//     if (mounted) {
//       widget.onLogin(userMap);
//       _navigateToDashboard(userMap);
//     }
//   }

//   Future<void> _loginWithLocalStorage(String email, String password) async {
//     final dataStorage = DataStorage();
//     final users = await dataStorage.getAllUsers();

//     Map<String, dynamic>? userMap;
//     for (var user in users) {
//       if (user['email']?.toString().trim() == email &&
//           user['password']?.toString().trim() == password) {
//         userMap = Map<String, dynamic>.from(user);
//         break;
//       }
//     }

//     if (userMap == null) {
//       throw Exception('Invalid email or password');
//     }

//     await _migrateLocalUserToFirebase(userMap, password);

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('user', jsonEncode(userMap));
//     await prefs.setBool('isLoggedIn', true);

//     if (mounted) {
//       widget.onLogin(userMap);
//       _navigateToDashboard(userMap);
//     }
//   }

//   Future<void> _migrateLocalUserToFirebase(Map<String, dynamic> localUser, String password) async {
//     try {
//       final email = localUser['email']?.toString().trim();
//       if (email == null) return;

//       final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );

//       final userId = userCredential.user!.uid;
//       final firebaseUserData = {
//         'uid': userId,
//         'email': email,
//         'display_name': localUser['display_name'] ?? email.split('@')[0],
//         'role': localUser['role'] ?? 'user',
//         'isOnline': true,
//       };

//       await _dbRef.child('users').child(userId).set(firebaseUserData);
//     } catch (e) {
//       print('Migration skipped: $e');
//     }
//   }

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final lang = context.watch<LanguageProvider>();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24.0),
//           child: Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//             child: Container(
//               constraints: const BoxConstraints(maxWidth: 400),
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Logo
//                   Container(
//                     width: 100,
//                     height: 100,
//                     decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
//                     child: ClipOval(
//                       child: Image.asset(
//                         'assets/images/logo.jpeg',
//                         fit: BoxFit.cover,
//                         errorBuilder: (c, e, s) =>
//                             const Icon(Icons.account_circle, size: 80, color: Colors.grey),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Text(lang.t('login') ?? 'Login',
//                       style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 30),
//                   TextField(
//                     controller: _emailController,
//                     keyboardType: TextInputType.emailAddress,
//                     enabled: !_isLoading,
//                     decoration: InputDecoration(
//                       labelText: lang.t('email') ?? 'Email',
//                       prefixIcon: const Icon(Icons.email_outlined),
//                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   TextField(
//                     controller: _passwordController,
//                     obscureText: _obscurePassword,
//                     enabled: !_isLoading,
//                     decoration: InputDecoration(
//                       labelText: lang.t('password') ?? 'Password',
//                       prefixIcon: const Icon(Icons.lock_outline),
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                             _obscurePassword ? Icons.visibility : Icons.visibility_off),
//                         onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
//                       ),
//                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                     ),
//                     onSubmitted: (_) => _handleSubmit(),
//                   ),
//                   if (_error.isNotEmpty) ...[
//                     const SizedBox(height: 10),
//                     Text(_error,
//                         style: const TextStyle(color: Colors.red, fontSize: 14),
//                         textAlign: TextAlign.center),
//                   ],
//                   const SizedBox(height: 30),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: _isLoading ? null : _handleSubmit,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF3F8858),
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                       ),
//                       child: _isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : Text(lang.t('loginButton') ?? 'Login'),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:training_app/context/language_provider.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:training_app/screens/dashboard_screen.dart';
import 'package:training_app/screens/data/all_categories.dart';
import 'package:training_app/utils/data_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class LoginScreen extends StatefulWidget {
  final Function(Map<String, dynamic>) onLogin;

  const LoginScreen({super.key, required this.onLogin});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref();

  String _error = '';
  bool _isLoading = false;
  bool _obscurePassword = true;

  Future<void> _loadUserFromFirebase(String userId) async {
    try {
      final userSnapshot = await _dbRef.child('users').child(userId).get();
      if (userSnapshot.exists && userSnapshot.value != null) {
        final userMap = Map<String, dynamic>.from(userSnapshot.value as Map);

        await _dbRef.child('users').child(userId).update({
          'lastActive': DateTime.now().toIso8601String(),
          'isOnline': true,
        });

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user', jsonEncode(userMap));
        await prefs.setBool('isLoggedIn', true);

        if (mounted) {
          widget.onLogin(userMap);
          _navigateToDashboard(userMap);
        }
      }
    } catch (e) {
      print('Error loading from Firebase: $e');
    }
  }

  void _navigateToDashboard(Map<String, dynamic> userMap) {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => DashboardScreen(
          user: userMap,
          allCategoriesData: ALL_CATEGORIES_DATA,
          onLogout: _handleLogout,
        ),
      ),
    );
  }

  Future<void> _handleLogout() async {
    try {
      await _auth.signOut();
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user');
      await prefs.remove('isLoggedIn');
    } catch (e) {
      print('Logout error: $e');
    }

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
            builder: (context) => LoginScreen(onLogin: widget.onLogin)),
        (route) => false,
      );
    }
  }

  Future<void> _handleSubmit() async {
    FocusScope.of(context).unfocus();

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        _error = 'Please enter both email and password';
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _error = '';
      _isLoading = true;
    });

    try {
      await _loginWithFirebase(email, password);
    } catch (e) {
      print("Firebase login failed: $e");
      try {
        await _loginWithLocalStorage(email, password);
      } catch (localError) {
        if (!mounted) return;
        setState(() {
          _error = localError.toString().replaceAll('Exception:', '');
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loginWithFirebase(String email, String password) async {
    final UserCredential userCredential =
        await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final User? user = userCredential.user;
    if (user == null) throw Exception('User authentication failed');

    final userRef = _dbRef.child('users').child(user.uid);
    final snapshot = await userRef.get();

    Map<String, dynamic> userMap;
    if (snapshot.exists && snapshot.value != null) {
      userMap = Map<String, dynamic>.from(snapshot.value as Map);
      await userRef.update({
        'lastActive': DateTime.now().toIso8601String(),
        'isOnline': true,
      });
    } else {
      userMap = {
        'uid': user.uid,
        'email': user.email,
        'display_name': user.displayName ?? email.split('@')[0],
        'role': 'user',
        'isOnline': true,
      };
      await userRef.set(userMap);
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user', jsonEncode(userMap));
    await prefs.setBool('isLoggedIn', true);

    if (mounted) {
      widget.onLogin(userMap);
      _navigateToDashboard(userMap);
    }
  }

  Future<void> _loginWithLocalStorage(String email, String password) async {
    final dataStorage = DataStorage();
    final users = await dataStorage.getAllUsers();

    Map<String, dynamic>? userMap;
    for (var user in users) {
      if (user['email']?.toString().trim() == email &&
          user['password']?.toString().trim() == password) {
        userMap = Map<String, dynamic>.from(user);
        break;
      }
    }

    if (userMap == null) {
      throw Exception('Invalid email or password');
    }

    await _migrateLocalUserToFirebase(userMap, password);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user', jsonEncode(userMap));
    await prefs.setBool('isLoggedIn', true);

    if (mounted) {
      widget.onLogin(userMap);
      _navigateToDashboard(userMap);
    }
  }

  Future<void> _migrateLocalUserToFirebase(
      Map<String, dynamic> localUser, String password) async {
    try {
      final email = localUser['email']?.toString().trim();
      if (email == null) return;

      final UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final userId = userCredential.user!.uid;
      final firebaseUserData = {
        'uid': userId,
        'email': email,
        'display_name': localUser['display_name'] ?? email.split('@')[0],
        'role': localUser['role'] ?? 'user',
        'isOnline': true,
      };

      await _dbRef.child('users').child(userId).set(firebaseUserData);
    } catch (e) {
      print('Migration skipped: $e');
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 4,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 400),
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo
                  Container(
                    width: 100,
                    height: 100,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/logo.jpeg',
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => const Icon(
                          Icons.account_circle,
                          size: 80,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    lang.t('login') ?? 'Login',
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 30),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    enabled: !_isLoading,
                    decoration: InputDecoration(
                      labelText: lang.t('email') ?? 'Email',
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    enabled: !_isLoading,
                    decoration: InputDecoration(
                      labelText: lang.t('password') ?? 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onSubmitted: (_) => _handleSubmit(),
                  ),
                  if (_error.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      _error,
                      style:
                          const TextStyle(color: Colors.red, fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleSubmit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3F8858),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white)
                          : Text(lang.t('loginButton') ?? 'Login'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}