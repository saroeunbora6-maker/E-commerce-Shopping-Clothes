import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}
int SelectIndex=0;

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
  drawer: Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        const DrawerHeader(
          decoration: BoxDecoration(color: Colors.brown),
          child: Text(
            "Menu",
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.home),
          title: const Text("Home"),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        ListTile(
          leading: const Icon(Icons.settings),
          title: const Text("Settings"),
          onTap: () {},
        ),
      ],
    ),
  ),
  appBar: AppBar(
    title: const Center(
      child: Text(
        "Products",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),
    actions: [
      IconButton(
        onPressed: () {},
        icon: const Icon(Icons.shopping_bag),
      ),
      const SizedBox(width: 28), 
    ],
  ),
  body: const Center(child: Text("No product")),
  bottomNavigationBar: BottomNavigationBar(
    currentIndex: SelectIndex,
    selectedItemColor: Colors.brown,
    unselectedItemColor: const Color.fromARGB(255, 98, 109, 115),
    type: BottomNavigationBarType.fixed,
    onTap: (index) {
      setState(() {
          SelectIndex=index;
      });
    },
  items: [
    BottomNavigationBarItem(
    icon: Icon(Icons.home),
    label: "Home"
    ),
     BottomNavigationBarItem(
   icon: Icon(Icons.favorite),
    label: "Favorite"
    ),
     BottomNavigationBarItem(
    icon: Icon(Icons.history),
    label: "History"
    ),
     BottomNavigationBarItem(
    icon: Icon(Icons.person),
    label: "Person"
    ),
  ],
  ),
);
  }
}