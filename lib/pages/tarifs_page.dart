import 'package:flutter/material.dart';
import 'payment_page.dart';   // On va créer cette page juste après

class TarifsPage extends StatelessWidget {
  const TarifsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Nos Tarifs'),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Nos Tarifs',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF1B6B3A)),
            ),
            const SizedBox(height: 10),
            const Text('Choisissez la formule qui vous convient', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 40),

            _buildTarifCard(
              context,
              title: 'Débutant',
              price: '35 000',
              unit: 'FCFA / mois',
              features: '2 cours par semaine\nSupport PDF\nGroupe de 8 max',
              color: Colors.green,
            ),
            const SizedBox(height: 20),

            _buildTarifCard(
              context,
              title: 'Intermédiaire',
              price: '45 000',
              unit: 'FCFA / mois',
              features: '3 cours par semaine\nConversation intensive\nSuivi individuel',
              color: Colors.blue,
            ),
            const SizedBox(height: 20),

            _buildTarifCard(
              context,
              title: 'Intensif / Avancé',
              price: '60 000',
              unit: 'FCFA / mois',
              features: '4 cours par semaine\nPréparation examens\nCours particuliers possibles',
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTarifCard(BuildContext context, {
    required String title,
    required String price,
    required String unit,
    required String features,
    required Color color,
  }) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(price, style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold, color: color)),
                const SizedBox(width: 8),
                Text(unit, style: const TextStyle(fontSize: 18, color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 24),
            Text(features, style: const TextStyle(fontSize: 16, height: 1.7), textAlign: TextAlign.center),
            const SizedBox(height: 28),

            // Bouton "Choisir cette formule"
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentPage(
                      formule: title,
                      price: '$price $unit',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Choisir cette formule', style: TextStyle(fontSize: 17)),
            ),
          ],
        ),
      ),
    );
  }
}