import 'package:flutter/material.dart';
import 'package:ultimate_sync_tool/colors.dart';
import 'dart:io'; // this is for acces folders and operation on them i guesse
// import 'package:path_provider/path_provider.dart'; // For mobile-friendly paths

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // This is int that points the bottom navigator bar
  int _currentNavigationIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: appBar(),
      body: Container(
        // Use Container to set background color
        color: Colors.tealAccent,
        child: Align(
          alignment: Alignment.topCenter,
          child: Text(
            'Tools',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),

      // bottomNavigationBar: NavigationBar(
      //   backgroundColor: backgroundColor,
      //   indicatorColor: textColor,
      //   selectedIndex: _currentNavigationIndex,
      //   onDestinationSelected: (value) {
      //     setState(() {
      //       _currentNavigationIndex = value;
      //     });
      //   },
      //   destinations: [
      //     NavigationDestination(icon: Icon(Icons.person), label: 'Account'),
      //     NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
      //     NavigationDestination(icon: Icon(Icons.edit), label: 'Config'),
      //   ],
      // ),
      bottomNavigationBar: BottomNavigationBar(
        // type: BottomNavigationBarType.fixed,
        currentIndex: _currentNavigationIndex,
        backgroundColor: backgroundColor,
        selectedItemColor: textColor,
        unselectedItemColor: textColor.withAlpha(190),

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.edit), label: 'Confitg'),
        ],
        onTap: (value) {
          setState(() {
            _currentNavigationIndex = value;
          });
        },
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      title: Text(
        'Ultimate Sync Tool',
        style: TextStyle(
          fontFamily: 'CourierPrime',
          color: textColor,
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      backgroundColor: backgroundColor,
      elevation: 0.0,
    );
  }
}
