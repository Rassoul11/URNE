import 'package:flutter/material.dart';

class CandidatureFormPage extends StatefulWidget {
  @override
  _CandidatureFormPageState createState() => _CandidatureFormPageState();
}

class _CandidatureFormPageState extends State<CandidatureFormPage> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _branchController = TextEditingController();
  final TextEditingController _motivationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Demande de Candidature'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _firstNameController,
                decoration: InputDecoration(labelText: 'Prénom'),
              ),
              TextFormField(
                controller: _lastNameController,
                decoration: InputDecoration(labelText: 'Nom'),
              ),
              TextFormField(
                controller: _levelController,
                decoration: InputDecoration(labelText: 'Niveau'),
              ),
              TextFormField(
                controller: _branchController,
                decoration: InputDecoration(labelText: 'Filière'),
              ),
              TextFormField(
                controller: _motivationController,
                decoration: InputDecoration(labelText: 'Motivation'),
                maxLines: 5,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Envoyer le formulaire ou effectuer une action
                  _submitForm();
                },
                child: Text('Envoyer'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Fonction pour soumettre le formulaire
  void _submitForm() {
    String firstName = _firstNameController.text;
    String lastName = _lastNameController.text;
    String level = _levelController.text;
    String branch = _branchController.text;
    String motivation = _motivationController.text;

    // Traiter les données du formulaire ici (par exemple, envoyer à un backend)
    print('Formulaire soumis :');
    print('Prénom : $firstName');
    print('Nom : $lastName');
    print('Niveau : $level');
    print('Filière : $branch');
    print('Motivation : $motivation');

    // Afficher un message de succès
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Formulaire soumis avec succès!')),
    );
  }
}
