// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:training_app/context/language_provider.dart';
// import 'package:training_app/screens/login_screen.dart';

// class LanguageSelectionScreen extends StatelessWidget {
//   final Function(Map<String, dynamic>)? onLogin;

//   const LanguageSelectionScreen({super.key, this.onLogin});

//   @override
//   Widget build(BuildContext context) {
//     // This function handles the logic for setting the language and navigating
//     void _handleLanguageSelect(String selectedLanguage) {
//       // 1. Update the language state via Provider
//       context.read<LanguageProvider>().setLanguage(selectedLanguage);

//       // 2. Navigate to LoginScreen and replace the current route
//       // so the user cannot "go back" to the language selection.
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => LoginScreen(
//             onLogin: onLogin ?? (user) {},
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [Color(0xFFF5F7FA), Color(0xFFC3CFE2)],
//           ),
//         ),
//         child: Center(
//           child: Container(
//             constraints: const BoxConstraints(maxWidth: 400),
//             margin: const EdgeInsets.symmetric(horizontal: 16),
//             child: Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Text(
//                       'HaiderConsultant Portal',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF2C3E50),
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     const Text(
//                       'Select Your Language\n(اپنی زبان منتخب کریں)',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(fontSize: 13, color: Color(0xFF555555)),
//                     ),
//                     const Divider(height: 32, thickness: 1),

//                     // Wrap ensures buttons stack on very small screens instead of overflowing
//                     Wrap(
//                       spacing: 12,
//                       runSpacing: 12,
//                       alignment: WrapAlignment.center,
//                       children: [
//                         _languageOption(
//                           onTap: () => _handleLanguageSelect('urdu'),
//                           isPakistan: true,
//                           mainText: 'اردو',
//                           subText: 'Urdu',
//                         ),
//                         _languageOption(
//                           onTap: () => _handleLanguageSelect('english'),
//                           isPakistan: false,
//                           mainText: 'English',
//                           subText: 'انگریزی',
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _languageOption({
//     required VoidCallback onTap,
//     required bool isPakistan,
//     required String mainText,
//     required String subText,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         width: 140,
//         padding: const EdgeInsets.symmetric(vertical: 16),
//         decoration: BoxDecoration(
//           border: Border.all(color: const Color(0xFFDCE1E6), width: 1.5),
//           borderRadius: BorderRadius.circular(12),
//           color: const Color(0xFFF8F9FA),
//         ),
//         child: Column(
//           children: [
//             Text(
//               isPakistan ? '🇵🇰' : '🇬🇧',
//               style: const TextStyle(fontSize: 32),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               mainText,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             Text(
//               subText,
//               style: const TextStyle(fontSize: 12, color: Colors.grey),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:training_app/context/language_provider.dart';
// import 'package:training_app/screens/login_screen.dart';

// class LanguageSelectionScreen extends StatelessWidget {
//   final Function(Map<String, dynamic>)? onLogin;

//   const LanguageSelectionScreen({super.key, this.onLogin});

//   @override
//   Widget build(BuildContext context) {
//     final lang = context.watch<LanguageProvider>();

//     Future<void> _handleLanguageSelect(String selectedLanguage) async {
//       // Save language
//       await context.read<LanguageProvider>().setLanguage(selectedLanguage);

//       // Navigate to LoginScreen
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => LoginScreen(
//             onLogin: onLogin ?? (user) {},
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [Color(0xFFF5F7FA), Color(0xFFC3CFE2)],
//           ),
//         ),
//         child: Center(
//           child: Container(
//             constraints: const BoxConstraints(maxWidth: 400),
//             margin: const EdgeInsets.symmetric(horizontal: 16),
//             child: Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 20,
//                   horizontal: 16,
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Text(
//                       'Haider Consultant Portal',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF2C3E50),
//                       ),
//                     ),
//                     const SizedBox(height: 8),

//                     // 🔥 THIS IS THE FIXED TRANSLATION LINE
//                     Text(
//                       lang.t('selectLanguage'),
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(
//                         fontSize: 13,
//                         color: Color(0xFF555555),
//                       ),
//                     ),

//                     const Divider(height: 32, thickness: 1),

//                     Wrap(
//                       spacing: 12,
//                       runSpacing: 12,
//                       alignment: WrapAlignment.center,
//                       children: [
//                         _languageOption(
//                           onTap: () => _handleLanguageSelect('urdu'),
//                           flag: '🇵🇰',
//                           mainText: 'اردو',
//                           subText: 'Urdu',
//                         ),
//                         _languageOption(
//                           onTap: () => _handleLanguageSelect('english'),
//                           flag: '🇬🇧',
//                           mainText: 'English',
//                           subText: 'انگریزی',
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _languageOption({
//     required VoidCallback onTap,
//     required String flag,
//     required String mainText,
//     required String subText,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         width: 140,
//         padding: const EdgeInsets.symmetric(vertical: 16),
//         decoration: BoxDecoration(
//           border: Border.all(color: const Color(0xFFDCE1E6), width: 1.5),
//           borderRadius: BorderRadius.circular(12),
//           color: const Color(0xFFF8F9FA),
//         ),
//         child: Column(
//           children: [
//             Text(flag, style: const TextStyle(fontSize: 32)),
//             const SizedBox(height: 8),
//             Text(
//               mainText,
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Text(
//               subText,
//               style: const TextStyle(
//                 fontSize: 12,
//                 color: Colors.grey,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:training_app/context/language_provider.dart';
import 'package:training_app/screens/login_screen.dart';
import 'package:training_app/screens/dashboard_screen.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF5F7FA), Color(0xFFC3CFE2)],
          ),
        ),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Training App',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C3E50),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Select your language / زبان منتخب کریں',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: Color(0xFF555555)),
                    ),
                    const Divider(height: 32, thickness: 1),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: [
                        _languageOption(
                          onTap: () => _handleLanguageSelect(context, 'urdu'),
                          flag: '🇵🇰',
                          mainText: 'اردو',
                          subText: 'Urdu',
                        ),
                        _languageOption(
                          onTap: () => _handleLanguageSelect(context, 'english'),
                          flag: '🇬🇧',
                          mainText: 'English',
                          subText: 'انگریزی',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleLanguageSelect(BuildContext context, String selectedLanguage) async {
    final provider = Provider.of<LanguageProvider>(context, listen: false);
    await provider.setLanguage(selectedLanguage);

    if (!context.mounted) return;

    // Navigate to LoginScreen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => LoginScreen(
          onLogin: (Map<String, dynamic> userData) async {
            // Setup presence system after login
            await _setupPresenceSystem(userData);
            
            // Fetch all categories data from Firebase
            final allCategoriesData = await _fetchCategoriesData();
            
            if (!context.mounted) return;
            
            // Navigate to DashboardScreen with all required parameters
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (builderContext) => DashboardScreen(
                  user: userData,
                  allCategoriesData: allCategoriesData,
                  onLogout: () async {
                    try {
                      await FirebaseAuth.instance.signOut();
                      print("🔓 User logged out successfully");
                      
                      if (builderContext.mounted) {
                        Navigator.pushAndRemoveUntil(
                          builderContext,
                          MaterialPageRoute(
                            builder: (context) => const LanguageSelectionScreen(),
                          ),
                          (route) => false,
                        );
                      }
                    } catch (e) {
                      print("❌ Error during logout: $e");
                    }
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Fetch all categories data from Firebase
  Future<Map<String, dynamic>> _fetchCategoriesData() async {
    try {
      final snapshot = await FirebaseDatabase.instance
          .ref('categories')
          .get();

      if (snapshot.exists) {
        final data = snapshot.value as Map<dynamic, dynamic>;
        // Convert to Map<String, dynamic>
        return Map<String, dynamic>.from(data.map(
          (key, value) => MapEntry(
            key.toString(),
            value is Map ? Map<String, dynamic>.from(value) : value,
          ),
        ));
      }
      
      print("⚠️ No categories found in database");
      return {};
    } catch (e) {
      print("❌ Error fetching categories: $e");
      return {};
    }
  }

  // Setup presence system for the logged-in user
  Future<void> _setupPresenceSystem(Map<String, dynamic> userMap) async {
    try {
      final String uid = (userMap['uid'] ?? userMap['id'] ?? '').toString();
      
      final String rawName = (userMap['Display_name'] ?? 
                              userMap['name'] ?? 
                              userMap['displayName'] ?? 
                              userMap['email'] ?? 
                              'User').toString();
      
      final String cleanedName = rawName.contains('@') 
          ? rawName.split('@').first 
          : rawName;

      if (uid.isNotEmpty) {
        final userRef = FirebaseDatabase.instance.ref('users/$uid');
        final connectedRef = FirebaseDatabase.instance.ref('.info/connected');

        connectedRef.onValue.listen((event) {
          final isConnected = event.snapshot.value as bool? ?? false;

          if (isConnected) {
            userRef.onDisconnect().update({
              'status': 'offline',
              'lastSeen': ServerValue.timestamp,
            });

            userRef.update({
              'status': 'online',
              'Display_name': cleanedName, 
              'lastSeen': ServerValue.timestamp,
            });
            
            print("🎯 Presence Active: $cleanedName is now ONLINE");
          }
        });
        
        print("🎯 Login Successful: $cleanedName (ID: $uid)");
      }
    } catch (e) {
      print("❌ Error in Setup Presence: $e");
    }
  }

  Widget _languageOption({
    required VoidCallback onTap,
    required String flag,
    required String mainText,
    required String subText,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 140,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFDCE1E6), width: 1.5),
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xFFF8F9FA),
        ),
        child: Column(
          children: [
            Text(flag, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 8),
            Text(mainText, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(subText, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}