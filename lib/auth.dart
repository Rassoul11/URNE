import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'menuE.dart';

void main() {
  runApp(Auth(
    title: 'Authentication',
  ));
}

class Auth extends StatelessWidget {
  const Auth({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: MyHomePage(title: ''),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  final LocalAuthentication _localAuthentication = LocalAuthentication();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 160),
              const Text(
                "Service central d'authentification",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  inherit: true,
                ),
              ),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 16),
                    TextFormField(
                      decoration: InputDecoration(labelText: 'Email'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez entrer un email';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        email = value!;
                      },
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      decoration: InputDecoration(labelText: 'Mot de passe'),
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez entrer un mot de passe';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        password = value!;
                      },
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();

                          // Authenticate with fingerprint
                          bool isAuthenticated =
                              await _authenticateWithBiometrics();
                          if (isAuthenticated) {
                            // Call your API to login here
                            print('Authentication successful!');
                          } else {
                            print('Authentication failed.');
                          }
                        }
                      },
                      child: Text('Connexion'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 40, 191, 45),
                        // ignore: deprecated_member_use
                        onPrimary: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding:
                            EdgeInsets.symmetric(horizontal: 90, vertical: 10),
                        textStyle: TextStyle(
                          fontSize: 25,
                          inherit: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              InkWell(
                onTap: () {
                  // Navigate to forgot password page
                },
                child: Text(
                  'Mot de passe oublié?',
                  style: TextStyle(
                    color: Colors.green,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> _authenticateWithBiometrics() async {
    bool isAuthenticated = false;
    try {
      isAuthenticated = await _localAuthentication.authenticate(
        localizedReason: 'Veuillez confirmer votre identité',
      );
    } catch (e) {
      print('Error authenticating: $e');
    }
    if (isAuthenticated) {
      // Navigation vers la page "MENU" si l'authentification réussit
      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MenuPage(userName: 'Binetou Fofana'),
          ));
    }
    return isAuthenticated;
  }
}
