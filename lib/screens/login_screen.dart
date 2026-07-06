import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void login() {

    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    if (username == "admin" && password == "1234") {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Connexion réussie", style: TextStyle(color:Colors.white),),
          backgroundColor: Colors.green,
        ),
      );

      // Navigation vers HomeScreen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
      ),
    );
    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Nom d'utilisateur ou mot de passe incorrect"),
          backgroundColor: Colors.red,
        ),
      );

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      
      backgroundColor: Colors.grey.shade100,
      
      body: Center(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(25),

          child: Card(

            elevation: 10,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: Padding(

              padding: const EdgeInsets.all(25),

              child: Column(

                mainAxisSize: MainAxisSize.min,
                
                children: [

                  const Icon(
                    Icons.note_alt,
                    size: 90,
                    color: Colors.indigo,
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Notes App",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Connectez-vous",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 30),

                  TextField(
                    controller: usernameController,
                    decoration: const InputDecoration(
                      labelText: "Nom d'utilisateur",
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Mot de passe",
                      prefixIcon: Icon(Icons.lock),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(

                    width: double.infinity,

                    height: 50,

                    child: ElevatedButton(

                      onPressed: login,

                      child: const Text(
                        "SE CONNECTER",
                        style: TextStyle(fontSize: 18),
                      ),

                    ),
                  ),
                 
                ],
              ),
            ),
          ),
          
        ),
       
      ),
    );
  }
}