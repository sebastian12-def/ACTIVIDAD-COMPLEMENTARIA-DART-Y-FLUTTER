import 'package:flutter/material.dart';

void main() {
  runApp(const MyTabsApp());
}

class MyTabsApp extends StatelessWidget {
  const MyTabsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TabsScreen(),
    );
  }
}

class TabsScreen extends StatelessWidget {
  const TabsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Número de pestañas
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text("Navegación con Tabs"),
          bottom: const TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.article_outlined),
                text: "Noticias",
              ),
              Tab(
                icon: Icon(Icons.message_outlined),
                text: "Mensajes",
              ),
              Tab(
                icon: Icon(Icons.person_outline),
                text: "Perfil",
              ),
            ],
          ),
        ),

        // Contenido de cada pestaña
        body: const TabBarView(
          children: [
            Center(child: Text("Pestaña de Noticias", style: TextStyle(fontSize: 20))),
            Center(child: Text("Pestaña de Mensajes", style: TextStyle(fontSize: 20))),
            Center(child: Text("Pestaña de Perfil", style: TextStyle(fontSize: 20))),
          ],
        ),
      ),
    );
  }
}
