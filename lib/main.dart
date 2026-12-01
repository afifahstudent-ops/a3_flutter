import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'dashboard.dart';

Future<void> main() async {
WidgetsFlutterBinding.ensureInitialized();

await Firebase.initializeApp(
options: DefaultFirebaseOptions.currentPlatform,
);

runApp(const SmartLaboratoryApp());
}

class SmartLaboratoryApp extends StatelessWidget {
const SmartLaboratoryApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Smart Laboratory Safety Monitoring',

theme: ThemeData(
useMaterial3: true,

colorScheme: ColorScheme.fromSeed(
seedColor: const Color(0xFF087EA4),
),

scaffoldBackgroundColor: const Color(0xFFF4F8FB),

appBarTheme: const AppBarTheme(
backgroundColor: Color(0xFF087EA4),
foregroundColor: Colors.white,
centerTitle: true,
elevation: 0,
),

fontFamily: 'Arial',
),

home: const DashboardPage(),
);
}
}