import 'package:flutter/material.dart';

class PaymentStepsPage extends StatefulWidget {
  final String paymentMethod;   // "Orange Money" ou "MTN Mobile Money"
  final String formule;
  final String price;

  const PaymentStepsPage({
    super.key,
    required this.paymentMethod,
    required this.formule,
    required this.price,
  });

  @override
  State<PaymentStepsPage> createState() => _PaymentStepsPageState();
}

class _PaymentStepsPageState extends State<PaymentStepsPage> {
  final TextEditingController phoneController = TextEditingController();
  String? paymentReference;
  bool isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.paymentMethod),
        backgroundColor: const Color(0xFF1B6B3A),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête
            Text(
              'Paiement ${widget.paymentMethod}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '${widget.formule} - ${widget.price}',
              style: const TextStyle(fontSize: 18, color: Colors.green),
            ),
            const SizedBox(height: 40),

            // Étapes de paiement
            const Text(
              'Suivez ces étapes pour payer :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),

            _buildStep(1, 'Ouvrez votre application ${widget.paymentMethod}'),
            _buildStep(2, 'Envoyez le montant exact : ${widget.price}'),
            _buildStep(3, 'Utilisez le numéro ci-dessous'),
            const SizedBox(height: 30),

            // Numéro à payer
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  const Text('Numéro de paiement', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 12),
                  Text(
                    widget.paymentMethod.contains('Orange')
                        ? '+237 655 123 456'
                        : '+237 677 889 900',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Champ pour entrer son numéro
            const Text('Votre numéro de compte', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: 'Ex: 690 12 34 56',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: const Icon(Icons.phone),
              ),
            ),

            const SizedBox(height: 40),

            // Bouton Valider le paiement
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: isProcessing ? null : _validatePayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B6B3A),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: isProcessing
                    ? const CircularProgressIndicator(color: Color.fromARGB(73, 13, 41, 41))
                    : const Text(
                        'J\'ai effectué le paiement',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
              ),
            ),

            if (paymentReference != null) ...[
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.green),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 50),
                    const SizedBox(height: 16),
                    const Text('Paiement enregistré !', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Text('Votre identifiant de référence :',
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text(
                      paymentReference!,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                    const SizedBox(height: 10),
                    const Text('Conservez cet identifiant. Nous vérifierons votre paiement dans les plus brefs délais.',
                        textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStep(int number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: const Color(0xFF1B6B3A),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text('$number', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  void _validatePayment() {
    if (phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez entrer votre numéro de compte')),
      );
      return;
    }

    setState(() => isProcessing = true);

    // Simulation de traitement (2 secondes)
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        isProcessing = false;
        paymentReference = 'REF-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Paiement enregistré avec succès !'),
          backgroundColor: Colors.green,
        ),
      );
    });
  }
}