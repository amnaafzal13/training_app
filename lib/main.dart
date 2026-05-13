// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:provider/provider.dart';
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:training_app/firebase_options.dart';
// import 'package:training_app/screens/login_screen.dart';
// import 'package:training_app/context/language_provider.dart';
// import 'package:training_app/screens/language_selection_screen.dart';
// import 'package:training_app/screens/dashboard_screen.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
  
//   try {
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
    
//     // 🔥 CRITICAL: Disable Firebase Auth persistence
//     await FirebaseAuth.instance.setPersistence(Persistence.NONE);
    
//     if (!kIsWeb) {
//       FirebaseDatabase.instance.setPersistenceEnabled(true);
//       FirebaseDatabase.instance.setPersistenceCacheSizeBytes(10000000);
//       print("✅ Database persistence enabled for mobile");
//     }
    
//     print("✅ Firebase Initialized Successfully");
//     print("✅ Auth persistence set to NONE - user must login every time");
//   } catch (e) {
//     print("❌ Firebase Initialization Error: $e");
//   }
  
//   runApp(const MyApp());
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   // Handles real-time status updates
//   Future<void> _setupPresenceSystem(String uid, String name) async {
//     final userRef = FirebaseDatabase.instance.ref('users/$uid');
//     final connectedRef = FirebaseDatabase.instance.ref('.info/connected');

//     connectedRef.onValue.listen((event) {
//       final isConnected = event.snapshot.value as bool? ?? false;

//       if (isConnected) {
//         userRef.onDisconnect().update({
//           'status': 'offline',
//           'lastSeen': ServerValue.timestamp,
//         });

//         userRef.update({
//           'status': 'online',
//           'Display_name': name, 
//           'lastSeen': ServerValue.timestamp,
//         });
        
//         print("🎯 Presence Active: $name is now ONLINE");
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider<LanguageProvider>(
//           create: (context) => LanguageProvider(),
//         ),
//       ],
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: 'Training App',
//         theme: ThemeData(
//           primaryColor: const Color(0xFF2E7D32),
//           useMaterial3: true,
//           colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
//         ),
//         initialRoute: '/',
//         routes: {
//           '/': (context) => const LanguageSelectionScreen(),
//         },
//         // Use onGenerateRoute for DashboardScreen since it needs parameters
//         onGenerateRoute: (settings) {
//           if (settings.name == '/home') {
//             return MaterialPageRoute(
//               builder: (context) => DashboardScreen(),
//             );
//           }
//           return null;
//         },
//         // Handle unknown routes
//         onUnknownRoute: (settings) {
//           return MaterialPageRoute(
//             builder: (context) => const LanguageSelectionScreen(),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:training_app/firebase_options.dart';
import 'package:training_app/context/language_provider.dart';
import 'package:training_app/screens/language_selection_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    
    // 🔥 CRITICAL: Disable Firebase Auth persistence
    await FirebaseAuth.instance.setPersistence(Persistence.NONE);
    
    if (!kIsWeb) {
      FirebaseDatabase.instance.setPersistenceEnabled(true);
      FirebaseDatabase.instance.setPersistenceCacheSizeBytes(10000000);
      print("✅ Database persistence enabled for mobile");
    }
    
    print("✅ Firebase Initialized Successfully");
    print("✅ Auth persistence set to NONE - user must login every time");
  } catch (e) {
    print("❌ Firebase Initialization Error: $e");
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<LanguageProvider>(
          create: (context) => LanguageProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false, // This removes the debug banner
        title: 'Training App',
        theme: ThemeData(
          primaryColor: const Color(0xFF2E7D32),
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        ),
        // Always start with LanguageSelectionScreen
        // User must select language and login every time app opens
        home: const LanguageSelectionScreen(),
      ),
    );
  }
}