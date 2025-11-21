import 'package:flutter/material.dart';

class CitasMedicasScreen extends StatelessWidget {
  const CitasMedicasScreen({super.key});

  final List<String> especialidades = const [
    "Medicina General",
    "Odontología",
    "Psicología",
    "Cardiología",
    "Neurología",
    "Ginecología",
    "Dermatología",
    "Pediatría",
    "Oftalmología",
    "Ortopedia",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Citas Médicas"),
        backgroundColor: Colors.orange,
      ),
      body: ListView.builder(
        itemCount: especialidades.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.orange),
              color: Colors.orange.shade50,
            ),
            child: ListTile(
              title: Text(especialidades[index]),
              leading: const Icon(Icons.arrow_right),
            ),
          );
        },
      ),
    );
  }
}
