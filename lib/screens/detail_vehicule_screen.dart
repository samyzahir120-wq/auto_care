import 'package:flutter/material.dart';
import 'ajouter_entretien_screen.dart';
class DetailVehiculeScreen extends StatelessWidget {
  final String nom;
  final String kilometrage;
  final String etat;

  const DetailVehiculeScreen({
    super.key,
    this.nom = 'Honda Civic 2009',
    this.kilometrage = '184 000 km',
    this.etat = 'Bon',
  });

  static const Color primary = Color(0xFF205C66);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F6),
      appBar: AppBar(
        title: const Text('Détails du véhicule'),
        backgroundColor: const Color(0xFFF4F6F6),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const Icon(
                Icons.directions_car,
                size: 65,
                color: primary,
              ),
              const SizedBox(height: 12),
              Text(
                nom,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: primary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      kilometrage,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Essence',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text('État général du véhicule'),
              Text(
                etat,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
              const SizedBox(height: 20),
              const Card(
                child: ListTile(
                  leading: Icon(Icons.history, color: primary),
                  title: Text('Historique des entretiens'),
                  subtitle: Text('Consulter les opérations'),
                  trailing: Icon(Icons.chevron_right),
                ),
              ),
             Card(
  child: ListTile(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              AjouterEntretienScreen(),
        ),
      );
    },
    leading: const Icon(Icons.build, color: primary),
    title: const Text('Ajouter un entretien'),
    subtitle: const Text('Signaler une opération'),
    trailing: const Icon(Icons.chevron_right),
  ),
),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Retour aux véhicules'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}