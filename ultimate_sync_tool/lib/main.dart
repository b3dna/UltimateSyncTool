import 'package:flutter/material.dart';
import 'package:ultimate_sync_tool/pages/home.dart';

void main() {
  runApp(const MyApp());
}

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//   @override
//   _MyHomePageState createState() => _MyHomePageState();
// }

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Inter, CourierPrime'),
      home: HomePage(),
    ); //M
  }
}
