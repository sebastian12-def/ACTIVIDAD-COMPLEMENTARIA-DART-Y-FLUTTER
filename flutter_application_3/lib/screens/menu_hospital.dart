import 'package:flutter/material.dart';
import 'citas_medicas.dart';

class MenuHospital extends StatelessWidget {
  const MenuHospital({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Menu Hospital"),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(   // ← Soluciona overflow
          child: Container(
            width: 360, // tamaño más grande para que quepa todo
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            
            decoration: BoxDecoration(
              border: Border.all(color: Colors.orange, width: 2),
              borderRadius: BorderRadius.circular(6),
              color: Colors.white,
            ),

            child: Column(
              children: [
                GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 25,       // Más espacio vertical
                  crossAxisSpacing: 15,       // Más espacio horizontal
                  childAspectRatio: 0.9,      // Ajusta altura de cada celda

                  children: [
                    _menuItem(
                      icon: Icons.local_hospital,
                      label: "Citas Médicas",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const CitasMedicasScreen()),
                        );
                      },
                    ),
                    _menuItem(icon: Icons.emergency, label: "Urgencias"),
                    _menuItem(icon: Icons.people, label: "Especialistas"),

                    _menuItem(icon: Icons.medication, label: "Farmacia"),
                    _menuItem(icon: Icons.person, label: "Pacientes"),
                    _menuItem(icon: Icons.healing, label: "Terapias"),

                    _menuItem(icon: Icons.science, label: "Laboratorio"),
                    _menuItem(icon: Icons.bloodtype, label: "Sangre"),
                    _menuItem(icon: Icons.fitness_center, label: "Rehabilitación"),

                    _menuItem(icon: Icons.book, label: "Consultas"),
                    _menuItem(icon: Icons.description, label: "Informes"),
                    _menuItem(icon: Icons.calendar_month, label: "Calendario"),

                    _menuItem(icon: Icons.payment, label: "Pagos"),
                    _menuItem(icon: Icons.contacts, label: "Contactos"),
                    _menuItem(icon: Icons.info, label: "Información"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 30, color: Colors.orange),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }
}
