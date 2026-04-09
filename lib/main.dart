import 'package:flutter/material.dart';
import 'package:project_thue_phong_tro/screens/auth/LoginScreen.dart';
import 'package:project_thue_phong_tro/screens/homePage/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
