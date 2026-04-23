import 'package:flutter/material.dart';
import 'payment_steps_page.dart';

class PaymentPage extends StatelessWidget {
  final String formule;
  final String price;

  const PaymentPage({
    super.key,
    required this.formule,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mode de Paiement'),
        backgroundColor: const Color(0xFF1B6B3A),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Résumé de la commande
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Votre formule',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    formule,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Montant : $price',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              'Choisissez votre mode de paiement',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 24),

            // Orange Money
            _buildPaymentOption(
              context,
              title: 'Orange Money',
              subtitle: 'Paiement rapide via Orange',
              imagePath: 'assets/images/orange_money.png',
              color: const Color(0xFFFF6600),
              onTap: () => _goToPaymentSteps(context, 'Orange Money'),
            ),

            const SizedBox(height: 20),

            // MTN Mobile Money
            _buildPaymentOption(
              context,
              title: 'MTN Mobile Money',
              subtitle: 'Paiement via MTN',
              imagePath: 'assets/images/mtn_mobile_money.png',
              color: const Color(0xFFFFCC00),
              onTap: () => _goToPaymentSteps(context, 'MTN Mobile Money'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String imagePath,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: color.withOpacity(0.7), width: 2.5),
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: Row(
          children: [
            // Logo
            Image.asset(
              imagePath,
              width: 70,
              height: 70,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.payment, size: 40, color: color),
                );
              },
            ),
            const SizedBox(width: 20),

            // Textes
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 15, color: Colors.grey),
                  ),
                ],
              ),
            ),

            Icon(Icons.arrow_forward_ios_rounded, color: color.withOpacity(0.7)),
          ],
        ),
      ),
    );
  }

  void _goToPaymentSteps(BuildContext context, String method) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentStepsPage(
          paymentMethod: method,
          formule: formule,
          price: price,
        ),
      ),
    );
  }
}