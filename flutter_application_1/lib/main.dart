import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/sports_screen.dart';
import 'screens/tech_screen.dart';
import 'screens/entertainment_screen.dart';

void main() {
  runApp(NewsApp());
}

class NewsApp extends StatefulWidget {
  @override
  State<NewsApp> createState() => _NewsAppState();
}

class _NewsAppState extends State<NewsApp> {
  int index = 0;

  final List<Widget> screens = [
    HomeScreen(),
    SportsScreen(),
    TechScreen(),
    EntertainmentScreen(),
  ];

  void changeScreen(int newIndex) {
    setState(() {
      index = newIndex;
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Aplicación de Noticias"),
        ),

        drawer: Drawer(
          child: ListView(
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Text("Menú",
                    style: TextStyle(color: Colors.white, fontSize: 22)),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text("Inicio"),
                onTap: () => changeScreen(0),
              ),
              ListTile(
                leading: Icon(Icons.sports_soccer),
                title: Text("Deportes"),
                onTap: () => changeScreen(1),
              ),
              ListTile(
                leading: Icon(Icons.computer),
                title: Text("Tecnología"),
                onTap: () => changeScreen(2),
              ),
              ListTile(
                leading: Icon(Icons.movie),
                title: Text("Entretenimiento"),
                onTap: () => changeScreen(3),
              ),
            ],
          ),
        ),

        body: IndexedStack(
          index: index,
          children: screens,
        ),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: index,
          onTap: (i) {
            setState(() {
              index = i;
            });
          },
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.home), label: "Inicio"),
            BottomNavigationBarItem(
                icon: Icon(Icons.sports_soccer), label: "Deportes"),
            BottomNavigationBarItem(
                icon: Icon(Icons.computer), label: "Tecnología"),
            BottomNavigationBarItem(
                icon: Icon(Icons.movie), label: "Entretenimiento"),
          ],
        ),
      ),
    );
  }
}
