import 'package:flutter/material.dart';
import'../models/entretien.dart';
class AjouterEntretienScreen extends StatefulWidget {
  const AjouterEntretienScreen({super.key});

  @override
  State<AjouterEntretienScreen> createState() =>
      _AjouterEntretienScreenState();
}

class _AjouterEntretienScreenState
    extends State<AjouterEntretienScreen> {
  final _formKey = GlobalKey<FormState>();

  static const Color primary = Color(0xFF205C66);

  String vehicule = 'Honda Civic 2009';
  final typeController = TextEditingController();
final dateController = TextEditingController();
final kilometrageController = TextEditingController();
final coutController = TextEditingController();
final notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F6),
      appBar: AppBar(
        title: const Text('Ajouter un entretien'),
        backgroundColor: const Color(0xFFF4F6F6),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const Icon(
                  Icons.build_circle_outlined,
                  size: 65,
                  color: primary,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Nouvel entretien',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 25),
                DropdownButtonFormField<String>(
                  initialValue: vehicule,
                  decoration: const InputDecoration(
                    labelText: 'Véhicule',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Honda Civic 2009',
                      child: Text('Honda Civic 2009'),
                    ),
                    DropdownMenuItem(
                      value: 'Toyota Yaris 2007',
                      child: Text('Toyota Yaris 2007'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      vehicule = value!;
                    });
                  },
                ),
                const SizedBox(height: 20),
              
              champ("Type d'entretien", Icons.build,
    controller: typeController),
const SizedBox(height: 20),

champ('Date', Icons.calendar_today,
    controller: dateController),
const SizedBox(height: 20),

champ('Kilométrage', Icons.speed,
    controller: kilometrageController),
const SizedBox(height: 20),

champ('Coût (\$)', Icons.attach_money,
    controller: coutController),
const SizedBox(height: 20),

champ('Notes', Icons.description,
    controller: notesController,
    obligatoire: false),
    const SizedBox(height: 30),
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: primary,
    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                 
                onPressed: () {
  if (_formKey.currentState!.validate()) {
    final entretien = Entretien(
      vehicule: vehicule,
      type: typeController.text,
      date: dateController.text,
      kilometrage: kilometrageController.text,
      cout: coutController.text,
      notes: notesController.text,
    );

    listeEntretiens.add(entretien);
    Navigator.pop(context);
  }
},
                  child: const Text('Enregistrer'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget champ(
  String label,
  IconData icone, {
  bool obligatoire = true,
  TextEditingController? controller,
}) {
  return TextFormField(
    controller: controller,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icone, color: primary),
      border: const OutlineInputBorder(),
    ),
    validator: (value) {
      if (obligatoire &&
          (value == null || value.trim().isEmpty)) {
        return 'Veuillez remplir ce champ';
      }
      return null;
    },
  );
}
}