import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tableau de Bord - Inscrits'),
        backgroundColor: const Color(0xFF1B6B3A),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('inscriptions')
            .orderBy('date_inscription', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("Aucune inscription pour le moment"));
          }

          final list = snapshot.data!.docs;
          final count = list.length;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  "Nombre total d'inscrits : $count",
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: WidgetStateProperty.all(const Color(0xFF1B6B3A)),
                    columns: const [
                      DataColumn(label: Text('N°', style: TextStyle(color: Colors.white))),
                      DataColumn(label: Text('Nom & Prénoms', style: TextStyle(color: Colors.white))),
                      DataColumn(label: Text('Téléphone', style: TextStyle(color: Colors.white))),
                      DataColumn(label: Text('Date', style: TextStyle(color: Colors.white))),
                      DataColumn(label: Text('Actions', style: TextStyle(color: Colors.white))),
                    ],
                    rows: list.asMap().entries.map((entry) {
                      final index = entry.key;
                      final data = entry.value.data() as Map<String, dynamic>;
                      final date = (data['date_inscription'] as Timestamp?)?.toDate();

                      return DataRow(
                        cells: [
                          DataCell(Text((index + 1).toString())),
                          DataCell(Text("${data['nom'] ?? ''} ${data['prenoms'] ?? ''}")),
                          DataCell(Text(data['whatsapp'] ?? '—')),
                          DataCell(Text(date != null ? "${date.day}/${date.month}/${date.year}" : '—')),
                          DataCell(Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => _editClient(context, entry.value.id, data),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _deleteClient(context, entry.value.id),
                              ),
                            ],
                          )),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _editClient(BuildContext context, String docId, Map<String, dynamic> data) {
    // Pour l'instant on affiche juste un message (on peut faire un formulaire plus tard)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Fonction modification en cours de développement")),
    );
  }

  void _deleteClient(BuildContext context, String docId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Supprimer ce client ?"),
        content: const Text("Cette action est irréversible."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
          TextButton(
            onPressed: () async {
              await FirebaseFirestore.instance.collection('inscriptions').doc(docId).delete();
              Navigator.pop(context);
            },
            child: const Text("Supprimer", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}