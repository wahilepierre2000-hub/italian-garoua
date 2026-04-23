import 'package:flutter/material.dart';
import 'nos_cours_page.dart';
import 'tarifs_page.dart';
import 'inscription_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF1B6B3A),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Center(
                child: Text(
                  'I',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Corso Italiano',
              style: TextStyle(
                color: Color(0xFF1B6B3A),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // 3 Boutons horizontaux (Accueil, Nos cours, Tarifs)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildNavButton('Accueil', true, () {}),
                  const SizedBox(width: 12),
                  _buildNavButton('Nos cours', false, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const NosCoursPage()));
                  }),
                  const SizedBox(width: 12),
                  _buildNavButton('Tarifs', false, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const TarifsPage()));
                  }),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Message de bienvenue
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Bienvenue,\nVous pouvez bien apprendre la langue italienne chez nous !',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B2A4A),
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 30),

            // Drapeau italien
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/images/drapeau_italie.png',
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => _buildItalianFlag(),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Message descriptif
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Vous vouvez voyager en Italie ou apprendre la langue italienne ? '
                'Nous sommes là pour vous aider ! Découvrez nos cours adaptés à tous les niveaux.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF666666),
                  height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 40),

            // ==================== DEUX BOUTONS SUR LA MÊME LIGNE ====================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  // Bouton Découvrir nos cours (à gauche)
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1B6B3A),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const NosCoursPage()));
                      },
                      child: const Text(
                        'Découvrir nos cours',
                        style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Bouton S'inscrire (à droite)
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF1B6B3A),
                        side: const BorderSide(color: Color(0xFF1B6B3A), width: 2),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const InscriptionPage()),
                        );
                      },
                      child: const Text(
                        "S'inscrire",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Texte sous les deux boutons
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Veuillez nous rejoindre pour plus de détails pour que nous travaillions ensemble',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 40),

            // Footer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 25),
              color: const Color(0xFFF5F5F5),
              child: const Column(
                children: [
                  Text(
                    'Rejoignez-nous et découvrez la langue et la culture italiennes !',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF1B6B3A), fontSize: 13),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '© 2026 Corso Italiano. Tous droits réservés.',
                    style: TextStyle(color: Color(0xFF999999), fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF1B6B3A) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive ? const Color(0xFF1B6B3A) : const Color(0xFFCCCCCC),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: isActive ? Colors.white : const Color(0xFF333333),
          ),
        ),
      ),
    );
  }

  Widget _buildItalianFlag() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black54, width: 8),
      ),
      child: Row(
        children: [
          Expanded(child: Container(color: const Color(0xFF009246))),
          Expanded(child: Container(color: Colors.white)),
          Expanded(child: Container(color: const Color(0xFFCE2B38))),
        ],
      ),
    );
  }
}