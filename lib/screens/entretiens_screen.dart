import 'package:flutter/material.dart';
import '../models/entretien.dart';
class EntretiensScreen extends StatelessWidget {
  const EntretiensScreen({super.key});

  static const Color primaryColor = Color(0xFF246B73);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F6),
      appBar: AppBar(
        title: const Text('Entretiens'),
        backgroundColor: const Color(0xFFF5F6F6),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 450),
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              const Text(
                'Mes entretiens',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Suivez les entretiens de vos véhicules',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 25),

              const Text(
                'Entretiens à venir',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              entretienCard(
                'Vidange moteur',
                'Honda Civic 2009',
                'Dans 12 jours',
                Icons.oil_barrel_outlined,
              ),

              entretienCard(
                'Inspection des freins',
                'Toyota Yaris 2007',
                'Inspection recommandée',
                Icons.build_outlined,
              ),

              const SizedBox(height: 20),

              const Text(
                'Historique des entretiens',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              entretienCard(
                'Changement des pneus',
                'Honda Civic 2009',
                'Terminé',
                Icons.check_circle_outline,
              ),

              entretienCard(
                'Remplacement du filtre à air',
                'Toyota Yaris 2007',
                'Terminé',
                Icons.check_circle_outline,
              ),
            ...listeEntretiens.map(
  (entretien) => entretienCard(
    entretien.type,
    entretien.vehicule,
    entretien.date,
    Icons.check_circle_outline,
  ),
),
],
          ),
        ),
      ),
    );
  }

  Widget entretienCard(
    String titre,
    String vehicule,
    String statut,
    IconData icone,
  ) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE4EEEE),
          child: Icon(icone, color: primaryColor),
        ),
        title: Text(
          titre,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(vehicule),
            Text(
              statut,
              style: const TextStyle(color: primaryColor),
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}