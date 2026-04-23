import 'package:flutter/material.dart';
import 'admin_page.dart';

class AdminLoginPage extends StatefulWidget {
  const AdminLoginPage({super.key});

  @override
  State<AdminLoginPage> createState() => _AdminLoginPageState();
}

class _AdminLoginPageState extends State<AdminLoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  String errorMessage = '';

  void _login() {
    setState(() => isLoading = true);

    if (usernameController.text.trim() == "italio" && 
        passwordController.text.trim() == "garoua2026") {
      
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminPage()),
      );
    } else {
      setState(() {
        errorMessage = "Identifiant ou mot de passe incorrect";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Connexion Admin"),
        backgroundColor: const Color(0xFF1B6B3A),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.admin_panel_settings, size: 90, color: Color(0xFF1B6B3A)),
            const SizedBox(height: 30),
            const Text("Accès Administrateur", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),

            TextField(
              controller: usernameController,
              decoration: const InputDecoration(labelText: "Nom d'utilisateur", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Mot de passe", border: OutlineInputBorder()),
            ),

            if (errorMessage.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Text(errorMessage, style: const TextStyle(color: Colors.red)),
              ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isLoading ? null : _login,
                style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 198, 206, 201)),
                child: isLoading
                    ? const CircularProgressIndicator(color: Color.fromARGB(255, 27, 179, 108))
                    : const Text("SE CONNECTER"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}