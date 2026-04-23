import 'package:flutter/material.dart';
import 'inscription_page.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Color(0xFF1B6B3A)),
        title: const Text('Nous contacter',
            style: TextStyle(
                color: Color(0xFF1B6B3A),
                fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                  vertical: 50, horizontal: 24),
              color: const Color(0xFF1B6B3A),
              child: Column(
                children: [
                  const Text('Contactez-nous',
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 10),
                  const Text(
                      'Nous sommes prêts à répondre à vos questions',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 15, color: Colors.white70)),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildInfo(Icons.phone, 'Téléphone',
                          '+237 697 59 46 70'),
                      _buildInfo(Icons.email, 'Email',
                          'toutou.izza\n@gmail.com'),
                      _buildInfo(Icons.location_on, 'Localisation',
                          'Garoua,\nCameroun'),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // ─── BOUTON S'INSCRIRE ─────────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFB8963E),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () => Navigator.push(context,
                          MaterialPageRoute(
                              builder: (_) => const InscriptionPage())),
                      child: const Text(
                        'S\'inscrire maintenant',
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              color: const Color(0xFFF5F5F5),
              child: Column(
                children: const [
                  Text(
                    'Rejoignez-nous et découvrez la langue et la culture italiennes !',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Color(0xFF1B6B3A), fontSize: 13),
                  ),
                  SizedBox(height: 8),
                  Text('© 2026 Corso Italiano. Tous droits réservés.',
                      style: TextStyle(
                          color: Color(0xFF999999), fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfo(IconData icone, String titre, String valeur) {
    return Column(
      children: [
        Icon(icone, color: Colors.white, size: 32),
        const SizedBox(height: 10),
        Text(titre,
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13)),
        const SizedBox(height: 4),
        Text(valeur,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}