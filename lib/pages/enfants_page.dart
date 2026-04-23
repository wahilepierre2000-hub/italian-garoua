import 'package:flutter/material.dart';

class EnfantsPage extends StatelessWidget {
  const EnfantsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Color(0xFF1B6B3A)),
        title: const Text('Pour les enfants et adultes',
            style: TextStyle(
                color: Color(0xFF1B6B3A),
                fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text('Cours pour enfants et adultes',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B2A4A))),
            const SizedBox(height: 20),
            _buildCarte(Icons.child_care, 'Enfants (6-12 ans)',
                'Méthodes ludiques et interactives. '
                'Apprentissage par le jeu et les chansons.'),
            _buildCarte(Icons.school, 'Adolescents (13-17 ans)',
                'Cours adaptés aux lycéens. '
                'Préparation aux examens et certifications.'),
            _buildCarte(Icons.person, 'Adultes',
                'Cours flexibles selon vos disponibilités. '
                'Apprentissage pratique et professionnel.'),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B6B3A),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Retour',
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarte(IconData icone, String titre, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF1B6B3A).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icone,
                color: const Color(0xFF1B6B3A), size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titre,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B2A4A))),
                const SizedBox(height: 6),
                Text(desc,
                    style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF666666),
                        height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}