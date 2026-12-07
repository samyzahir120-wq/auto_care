import 'package:flutter/material.dart';
import 'detail_vehicule_screen.dart';
class VehiculesScreen extends StatelessWidget {
  const VehiculesScreen({super.key});

  static const Color primaryColor = Color(0xFF246B73);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F6),
      body: SafeArea(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 450),
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                const Text(
                  'Mes véhicules',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  '2 véhicules enregistrés',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 20),

                vehicleCard(
  context,
  'Honda Civic 2009',
  'Essence • 184 000 km',
  'État général : Bon',
),

vehicleCard(
  context,
  'Toyota Yaris 2007',
  'Essence • 165 000 km',
  'Inspection recommandée',
),
                const SizedBox(height: 20),

                const ListTile(
                  tileColor: Color(0xFFE4EEEE),
                  title: Text('Suivi Auto Care'),
                  subtitle: Text(
                    '2 véhicules actifs',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Icon(
                    Icons.check_circle,
                    color: primaryColor,
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 48),
                  ),
                  child: const Text('+ Ajouter un véhicule'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

 Widget vehicleCard(
  BuildContext context,
  String title,
  String subtitle,
  String status,
) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetailVehiculeScreen(
 nom: title,
kilometrage: subtitle.split(' • ').last,
etat: status.replaceFirst('État général : ', ''),
      ),
    ),
  );
},
        contentPadding: const EdgeInsets.all(15),
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFE4EEEE),
          child: Icon(
            Icons.directions_car,
            color: primaryColor,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(subtitle),
            const SizedBox(height: 5),
            Text(
              status,
              style: const TextStyle(
                color: primaryColor,
                fontSize: 12,
              ),
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}