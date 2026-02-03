// ignore_for_file: prefer_const_constructors, sort_child_properties_last, avoid_print

import 'package:flutter/material.dart';
import 'auth.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Urne Virtuel'),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                child: Image.asset('assets/images/urne.png'),
                width: 200,
                height: 200,
              ),
              SizedBox(height: 40),
              Text(
                'Bienvenue sur Urne Virtuel',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 40),
              Builder(
                builder: (context) {
                  return ElevatedButton(
                    onPressed: () {
                      print('BuildContext: $context');
                      Navigator.pushNamed(context, '/auth');
                    },
                    child: Text(
                      'Demarrer',
                    ),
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
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 40),
              Image.asset('assets/images/unchk.png'),
            ],
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      routes: {
        '/auth': (context) => Auth(title: 'Authentication'),
      },
    );
  }
}
