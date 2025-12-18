import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("À propos")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // LOGO (Icone pour l'instant)
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.bedtime, size: 80, color: Colors.blue),
            ),
            const SizedBox(height: 20),
            
            const Text(
              "SleepSaver",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Dormez mieux, vivez mieux.",
              style: TextStyle(fontSize: 16, color: Colors.grey, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 40),

            // DESCRIPTION
            const Card(
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  "SleepSaver est une application conçue pour vous aider à suivre vos cycles de sommeil et améliorer votre hygiène de vie grâce à des statistiques détaillées.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, height: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // L'ÉQUIPE
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("L'Équipe Projet", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            _buildMemberTile("Thierry Kouame", "Développeur Lead & Chef de Projet"),
            _buildMemberTile("Daniel Assa ", "Conception UML"),
            _buildMemberTile("Lylian Abel Gnanda ", " Design"),
            _buildMemberTile("Flemoye N'dry", "Tests Applicatifs"),
            
            const SizedBox(height: 30),
            const Text("© 2025 - Sleep Saver", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildMemberTile(String name, String role) {
    return ListTile(
      leading: CircleAvatar(child: Text(name[0])), // Initiale du prénom
      //leading: const Image(image:   AssetImage('assets/images/residence.jpg'), width: 40, height: 40),
      //leading : Image.asset('assets/images/residence.jpg', width: 40, height: 40),

      title: Text(name),
      subtitle: Text(role),
      contentPadding: EdgeInsets.zero,
    );
  }
}