import 'package:flutter/material.dart';
// import 'package:project_flutter_RoomZy/screens/auth/login_screen.dart'; // unused
// import 'package:project_flutter_RoomZy/screens/homePage/main_screen.dart'; // unused
// import 'package:project_flutter_RoomZy/screens/innkeeper/contracts_screen.dart'; // unused
import 'screens/innkeeper/main_screen.dart';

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
      home: const LandlordMainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
