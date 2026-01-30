import 'package:flutter/material.dart';
import 'package:project_assignment_app/app/screen/favorite_page.dart';
import 'package:project_assignment_app/app/screen/history_page.dart';
import 'package:project_assignment_app/app/screen/homePage.dart';
import 'package:project_assignment_app/app/screen/profile_page.dart';

class MainPage extends StatefulWidget {
  @override
  State<MainPage> createState() => _MainPageState();
}
class _MainPageState extends State<MainPage> {
  int SelectIndex = 0;
  final List<Widget> pages = [
    Homepage(),
    FavoritePage(),
    HistoryPage(),
    ProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[SelectIndex], 
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: SelectIndex,
        selectedItemColor: Colors.brown,
        unselectedItemColor: const Color.fromARGB(255, 98, 109, 115),
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            SelectIndex = index; 
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: "History",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
