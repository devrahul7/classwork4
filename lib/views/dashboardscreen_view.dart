import 'package:classwork4/views/arithmeticscreen_view.dart';
import 'package:classwork4/views/imagescreen_view.dart';
import 'package:classwork4/views/palidromescreen_view.dart';
import 'package:classwork4/views/simpleinterest_view.dart';
import 'package:flutter/material.dart';

class DashboardscreenView extends StatefulWidget {
  const DashboardscreenView({super.key});

  @override
  State<DashboardscreenView> createState() => _DashboardscreenViewState();
}

class _DashboardscreenViewState extends State<DashboardscreenView> {
  int _selectedIndex = 0;

  // FIX: Marked the list as final for better performance
  final List<Widget> bottomScreenLst = [
    const ArithmeticscreenView(),
    const ImagescreenView(),
    const PalidromescreenView(),
    const SimpleinterestView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Dashboard",
          style: TextStyle(fontFamily: 'OpenSans-Bold', fontSize: 30),
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Arithmetics"),
          BottomNavigationBarItem(icon: Icon(Icons.photo), label: "Photos"),
          BottomNavigationBarItem(
            icon: Icon(Icons.numbers),
            label: "Palindrome",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: "SI"),
        ],
        backgroundColor: const Color.fromARGB(255, 29, 14, 192),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      body: bottomScreenLst[_selectedIndex],
    );
  }
}
