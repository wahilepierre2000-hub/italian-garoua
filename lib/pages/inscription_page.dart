import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'admin_login_page.dart';   // ← Import pour le bouton Admin

class InscriptionPage extends StatefulWidget {
  const InscriptionPage({super.key});

  @override
  State<InscriptionPage> createState() => _InscriptionPageState();
}

class _InscriptionPageState extends State<InscriptionPage> {
  final _formKey = GlobalKey<FormState>();

  final nomController = TextEditingController();
  final prenomController = TextEditingController();
  final emailController = TextEditingController();
  final whatsappController = TextEditingController();

  DateTime? dateNaissance;
  String? genre;
  String? classe;
  String? niveauItalien;
  String? objectif;
  String? disponibilite;
  bool engagement = false;

  bool isLoading = false;

  final Color vert = const Color(0xFF1B6B3A);

  Future<void> _choisirDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => dateNaissance = picked);
    }
  }

  Future<void> _soumettre() async {
    if (!_formKey.currentState!.validate() || !engagement) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs et accepter l\'engagement')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseFirestore.instance.collection('inscriptions').add({
        'nom': nomController.text.trim(),
        'prenom': prenomController.text.trim(),
        'date_naissance': dateNaissance?.toIso8601String(),
        'genre': genre,
        'email': emailController.text.trim(),
        'whatsapp': whatsappController.text.trim(),
        'classe': classe,
        'niveau_italien': niveauItalien,
        'objectif': objectif,
        'disponibilite': disponibilite,
        'engagement': engagement,
        'date_inscription': FieldValue.serverTimestamp(),
        'statut': 'En attente',
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ Inscription réussie !'), backgroundColor: Colors.green),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e'), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: vert,
        title: const Text('Inscription', style: TextStyle(fontWeight: FontWeight.bold)),
        foregroundColor: Colors.white,
        // ==================== BOUTON ADMIN EN HAUT À DROITE ====================
        actions: [
  TextButton.icon(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AdminLoginPage()),
      );
    },
    icon: const Icon(Icons.admin_panel_settings, color: Colors.white),
    label: const Text('Admin', style: TextStyle(color: Colors.white)),
  ),
],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Veuillez vous enregistrer', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Remplissez le formulaire ci-dessous', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 30),

              _buildSectionTitle('Informations personnelles'),
              TextFormField(controller: nomController, decoration: _inputDecoration('Nom complet'), validator: (v) => v!.isEmpty ? 'Requis' : null),
              const SizedBox(height: 12),
              TextFormField(controller: prenomController, decoration: _inputDecoration('Prénoms'), validator: (v) => v!.isEmpty ? 'Requis' : null),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: _choisirDate,
                child: _buildSelecteurDate(),
              ),

              const SizedBox(height: 25),
              _buildSectionTitle('Coordonnées'),
              TextFormField(controller: emailController, decoration: _inputDecoration('Adresse email'), keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 12),
              TextFormField(controller: whatsappController, decoration: _inputDecoration('Numéro WhatsApp / Telegram'), keyboardType: TextInputType.phone),

              const SizedBox(height: 25),
              _buildSectionTitle('Informations sur l\'apprentissage'),
              _buildDropdown('Niveau actuel en italien', niveauItalien, ['Débutant (A1)', 'Intermédiaire (A2/B1)', 'Avancé (B2)', 'Je ne sais pas'], (val) => setState(() => niveauItalien = val)),
              const SizedBox(height: 12),
              _buildDropdown('Objectif principal', objectif, ['Apprendre les bases', 'Maîtriser la grammaire', 'Préparer un examen', 'Améliorer la conversation'], (val) => setState(() => objectif = val)),

              const SizedBox(height: 25),
              _buildSectionTitle('Disponibilité'),
              _buildDropdown('Créneaux préférés', disponibilite, [
                'Lundi / Mercredi / Vendredi (16H-18H)',
                'Samedi / Dimanche (9H-12H)',
                'En ligne (horaires flexibles)'
              ], (val) => setState(() => disponibilite = val)),

              const SizedBox(height: 25),
              CheckboxListTile(
                title: const Text("Je m'engage à utiliser cette plateforme pour mon apprentissage de l'italien et à respecter les règles de la communauté."),
                value: engagement,
                onChanged: (val) => setState(() => engagement = val!),
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: vert,
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _soumettre,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: vert,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('S\'INSCRIRE', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ====================== WIDGETS RÉUTILISABLES ======================
  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      filled: true,
      fillColor: Colors.white,
    );
  }

  Widget _buildDropdown(String label, String? value, List<String> items, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              hint: Text('Sélectionner', style: TextStyle(color: Colors.grey[400])),
              isExpanded: true,
              onChanged: onChanged,
              items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSelecteurDate() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            dateNaissance == null ? 'Sélectionner votre date de naissance' : '${dateNaissance!.day.toString().padLeft(2,'0')}/${dateNaissance!.month.toString().padLeft(2,'0')}/${dateNaissance!.year}',
            style: TextStyle(color: dateNaissance == null ? Colors.grey[400] : Colors.black87),
          ),
          const Icon(Icons.calendar_today, color: Color(0xFF1B6B3A)),
        ],
      ),
    );
  }
}