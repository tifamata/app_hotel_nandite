class Chambre {
  final String nom;
  final int prix; // FCFA par nuit

  const Chambre({required this.nom, required this.prix});

  factory Chambre.fromJson(Map<String, dynamic> json) => Chambre(
        nom: json['nom'] as String,
        prix: int.parse(json['prix'].toString()),
      );
}

class ServiceHotel {
  final String nom;
  final int prix; // FCFA
  final bool parNuit;

  const ServiceHotel(this.nom, this.prix, {this.parNuit = false});
}

// Tout ce que le client a saisi : on le passe à la page récapitulatif.
class Reservation {
  final DateTime dateDebut;
  final DateTime dateFin;
  final int adultes;
  final int enfants;
  final Chambre chambre;
  final List<ServiceHotel> services;
  final String prenom;
  final String nom;
  final String email;
  final String telephone;

  Reservation({
    required this.dateDebut,
    required this.dateFin,
    required this.adultes,
    required this.enfants,
    required this.chambre,
    required this.services,
    required this.prenom,
    required this.nom,
    required this.email,
    required this.telephone,
  });

  // En UTC pour éviter les erreurs dues aux changements d'heure.
  int get nuits => DateTime.utc(dateFin.year, dateFin.month, dateFin.day)
      .difference(DateTime.utc(dateDebut.year, dateDebut.month, dateDebut.day))
      .inDays;

  int get total {
    var somme = chambre.prix * nuits;
    for (final s in services) {
      somme += s.parNuit ? s.prix * nuits : s.prix;
    }
    return somme;
  }

  // Pour envoyer la réservation à l'API (page confirmation).
  Map<String, dynamic> toJson() => {
        'dateDebut': dateDebut.toIso8601String(),
        'dateFin': dateFin.toIso8601String(),
        'adultes': adultes,
        'enfants': enfants,
        'chambre': chambre.nom,
        'services': services.map((s) => s.nom).toList(),
        'prenom': prenom,
        'nom': nom,
        'email': email,
        'telephone': telephone,
        'total': total,
      };
}
