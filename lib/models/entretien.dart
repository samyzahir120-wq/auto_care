class Entretien {
  final String vehicule;
  final String type;
  final String date;
  final String kilometrage;
  final String cout;
  final String notes;

  Entretien({
    required this.vehicule,
    required this.type,
    required this.date,
    required this.kilometrage,
    required this.cout,
    required this.notes,
  });
}

final List<Entretien> listeEntretiens = [];