import 'package:flutter/material.dart';
import 'tarifs_page.dart';

class CoursPage extends StatelessWidget {
  const CoursPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Color(0xFF1B6B3A)),
        title: const Text(
          'Nos cours',
          style: TextStyle(
            color: Color(0xFF1B6B3A),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const SizedBox(height: 20),

              Container(
                  width: 50,
                  height: 3,
                  color: const Color(0xFFB8963E)),

              const SizedBox(height: 16),

              const Text(
                'Nos cours',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B2A4A),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Pour tous les niveaux et tous les objectifs',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF1B6B3A),
                ),
              ),

              const SizedBox(height: 30),

              _buildCarteCours(
                icone: Icons.menu_book,
                titre: 'Pour tous les niveaux',
                description:
                    'Débutants, intermédiaires, avancés — Nous '
                    'adaptons nos cours à votre niveau.',
              ),

              const SizedBox(height: 16),

              _buildCarteCours(
                icone: Icons.people,
                titre: 'Pour les enfants et adultes',
                description:
                    'Cours adaptés à chaque âge avec des '
                    'méthodes pédagogiques modernes.',
              ),

              const SizedBox(height: 16),

              _buildCarteCours(
                icone: Icons.flight,
                titre: 'Pour voyageurs et professionnels',
                description:
                    'Étudiants, travailleurs, passionnés — Tous nos '
                    'cours sont personnalisables.',
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B6B3A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const TarifsPage()),
                  ),
                  child: const Text(
                    'Voir le tableau des tarifs',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCarteCours({
    required IconData icone,
    required String titre,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
                color: const Color(0xFF1B6B3A), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titre,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B2A4A),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF666666),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}