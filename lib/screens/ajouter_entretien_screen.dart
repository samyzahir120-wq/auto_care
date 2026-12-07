import 'package:flutter/material.dart';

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
                champ('Type d’entretien', Icons.build),
                const SizedBox(height: 20),
                champ('Date', Icons.calendar_today),
                const SizedBox(height: 20),
                champ('Kilométrage', Icons.speed),
                const SizedBox(height: 20),
                champ('Coût (\$)', Icons.attach_money),
                const SizedBox(height: 20),
                champ('Notes', Icons.description,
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
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text('Formulaire validé'),
                        ),
                      );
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
  }) {
    return TextFormField(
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