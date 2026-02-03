import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class VotePage extends StatefulWidget {
  @override
  _VotePageState createState() => _VotePageState();
}

class _VotePageState extends State<VotePage> {
  List<String> imageNames = [
    'Binetou Fofana',
    'Moussa Ba',
    'Abdou Diop',
    'Khadija Kane',
    // Ajoutez d'autres noms d'images ici
  ];

  List<String> imagePaths = [
    'assets/images/B.jpg',
    'assets/images/H2.jpg',
    'assets/images/H1.jpg',
    'assets/images/F1.jpg',
    // Ajoutez les chemins d'autres images correspondantes ici
  ];

  List<bool> checkedList = [];
  final LocalAuthentication _localAuth = LocalAuthentication();

  @override
  void initState() {
    super.initState();
    checkedList = List<bool>.filled(imageNames.length, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Choisissez un candidat'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(
            'assets/images/urne.png', // Chemin vers votre image
            width: 100, // Largeur de l'image
            height: 100, // Hauteur de l'image
            fit: BoxFit.contain, // Ajustement de la taille de l'image
          ),
          SizedBox(height: 80),
          Container(
            padding: EdgeInsets.all(16.0),
            color: Colors.grey[200],
            child: Text(
              'Choisissez un candidat',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 30),
          Expanded(
            child: ListView.builder(
              itemCount: imageNames.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(imageNames[index]),
                  value: checkedList[index],
                  onChanged: (bool? value) {
                    setState(() {
                      checkedList[index] = value!;
                    });
                  },
                  secondary: CircleAvatar(
                    backgroundImage: AssetImage(
                      imagePaths[index],
                    ),

                    // Utilisez le chemin d'image spécifique à cet élément
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 60),
          ElevatedButton(
            onPressed: _authenticateAndSendVote,
            child: Text('Valider'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromARGB(255, 40, 105, 191),
              // ignore: deprecated_member_use
              onPrimary: Colors.white,
              minimumSize: Size(100, 40),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _authenticateAndSendVote() async {
    bool authenticated = false;

    try {
      authenticated = await _localAuth.authenticate(
        localizedReason: 'Veuillez confirmer votre identité',
      );
    } catch (e) {
      print('Erreur d\'authentification: $e');
    }

    if (authenticated) {
      _showVoteValidatedMessage();
    }
  }

  void _showVoteValidatedMessage() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Vote validé'),
          content: Text('Votre vote a été enregistré avec succès!'),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
