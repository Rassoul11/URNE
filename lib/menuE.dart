import 'package:flutter/material.dart';
import 'candidature_form_page.dart';
import 'vote_page.dart';

class MenuPage extends StatelessWidget {
  final String userName; // Nom de l'utilisateur
  MenuPage({required this.userName});

  @override
  Widget build(BuildContext context) {
    // Extraire les premières lettres du nom de l'utilisateur pour les initiales
    String initials = _extractInitials(userName);

    return Scaffold(
      appBar: AppBar(
        title: Text('Menu'),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 50), // Espacement vers le haut
            // CircleAvatar avec les initiales du nom de l'utilisateur
            CircleAvatar(
              backgroundColor: Colors.green,
              radius: 50,
              child: Text(
                initials,
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),

            SizedBox(height: 20), // Espacement sous les initiales

            // Texte de bienvenue avec le nom de l'utilisateur
            Text(
              'Bienvenue',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 80), // Espacement sous le texte

            ElevatedButton(
              onPressed: () {
                // Naviguer vers la page du formulaire
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => CandidatureFormPage()),
                );
              },
              child: Text('Demande\u00A0de\u00A0candidature'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 40, 191, 45),
                // ignore: deprecated_member_use
                onPrimary: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.symmetric(horizontal: 60, vertical: 5),
                textStyle: TextStyle(
                  fontSize: 24,
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Naviguer vers la page de vote
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => VotePage()),
                );
              },
              child: Text('Effectuer une vote'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 40, 191, 45),
                // ignore: deprecated_member_use
                onPrimary: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.symmetric(horizontal: 95, vertical: 5),
                textStyle: TextStyle(
                  fontSize: 24,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Fonction utilitaire pour extraire les initiales du nom de l'utilisateur
String _extractInitials(String fullName) {
  List<String> nameParts = fullName.split(' ');
  String initials = '';

  if (nameParts.isNotEmpty) {
    for (var part in nameParts) {
      if (part.isNotEmpty) {
        initials += part[0].toUpperCase();
      }
    }
  }
  return initials;
}
