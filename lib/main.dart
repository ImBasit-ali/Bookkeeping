import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:my_bookkeeping/ui/splash_screen.dart';
import 'package:device_preview/device_preview.dart';
import 'firebase_options.dart';
import 'firebase_services/auth_services.dart';
import 'firebase_services/database_services.dart';
import 'package:provider/provider.dart';
void main() async{

WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
  // runApp(
  //     DevicePreview(
  //         builder: (context)=>
  //             MyApp()
  //     )
  // );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthService>(create: (_) => AuthService()),
        Provider<DatabaseService>(create: (_) => DatabaseService()),
      ],
      child: MaterialApp(
        title: 'My Bookkeeping Pro',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          fontFamily: 'Inter',
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: SplashScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}