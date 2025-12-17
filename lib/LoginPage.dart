import 'package:flutter/material.dart';
import 'package:grand_devoir/Booklist.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPage();
}

class _LoginPage extends State<LoginPage> {
  final ControllerLogin = TextEditingController();
  final ControllerPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("Page login"),

          // LOGIN
          TextField(
            controller: ControllerLogin,
            decoration: InputDecoration(
              label: Text("LOGIN"),
              hintText: "Entrez votre nom",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              prefixIcon: Icon(Icons.person),
            ),
          ),

          SizedBox(height: 10),

          // PASSWORD (obligatoire pour éviter l'erreur)
          TextField(
            controller: ControllerPassword,
            obscureText: true,
            decoration: InputDecoration(
              label: Text("PASSWORD"),
              hintText: "Entrez votre mot de passe",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              prefixIcon: Icon(Icons.lock),
            ),
          ),
          SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              if (ControllerLogin.text == "Soka" &&
                  ControllerPassword.text == "Hakuna") {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const BookList()),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Login ou mot de passe incorrect')),
                );
              }
            },
            child: Text('Connexion'),
          ),
        ],
      ),
    );
  }
}
