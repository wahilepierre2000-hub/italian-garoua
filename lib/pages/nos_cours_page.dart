import 'package:flutter/material.dart';
import 'inscription_page.dart';
import 'tarifs_page.dart';

class NosCoursPage extends StatelessWidget {
  const NosCoursPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Nos cours', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Nos cours',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1B6B3A)),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pour tous les niveaux et tous les objectifs',
              style: TextStyle(fontSize: 17, color: Colors.green),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 50),

            _buildCourseCard(
              icon: Icons.menu_book,
              title: 'Pour tous les niveaux',
              subtitle: 'Débutants, intermédiaires, avancés',
              description: 'Nous adaptons nos cours à votre niveau actuel.',
              color: const Color(0xFF1B6B3A),
              onTap: () => _showLevelDialog(context),
            ),
            const SizedBox(height: 18),

            _buildCourseCard(
              icon: Icons.groups,
              title: 'Pour les enfants et adultes',
              subtitle: 'Tous les âges',
              description: 'Cours adaptés à chaque âge avec des méthodes pédagogiques modernes.',
              color: Colors.purple,
              onTap: () => _showAgeDialog(context),
            ),
            const SizedBox(height: 18),

            _buildCourseCard(
              icon: Icons.flight,
              title: 'Pour voyageurs et professionnels',
              subtitle: 'Étudiants, travailleurs, passionnés',
              description: 'Cours personnalisables selon vos besoins spécifiques.',
              color: Colors.orange,
              onTap: () => _showTravelDialog(context),
            ),

            const SizedBox(height: 60),

            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TarifsPage())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B6B3A),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text(
                  'Voir le tableau des tarifs',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String description,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, size: 36, color: color),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(subtitle, style: TextStyle(fontSize: 15, color: color, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 10),
                    Text(description, style: const TextStyle(fontSize: 15, height: 1.45)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Dialogues simples
  void _showLevelDialog(BuildContext context) => _showDialog(context, 'Niveaux disponibles', '• Débutant (A1)\n• Intermédiaire (A2/B1)\n• Avancé (B2)');
  void _showAgeDialog(BuildContext context) => _showDialog(context, 'Pour tous les âges', '• Enfants (ludique)\n• Adolescents\n• Adultes');
  void _showTravelDialog(BuildContext context) => _showDialog(context, 'Voyageurs & Professionnels', '• Italien touristique\n• Italien des affaires\n• Préparation aux examens');

  void _showDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content, style: const TextStyle(fontSize: 16, height: 1.6)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Fermer')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const InscriptionPage()));
            },
            child: const Text("S'inscrire maintenant"),
          ),
        ],
      ),
    );
  }
}