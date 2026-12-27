import 'package:app_hotel_nandite/models/reservation.dart';
import 'package:app_hotel_nandite/services/api_service.dart';
import 'package:app_hotel_nandite/utils/routeur.dart';
import 'package:flutter/material.dart';

class PageReservation extends StatefulWidget {
  const PageReservation({super.key});

  @override
  State<PageReservation> createState() => _PageReservationState();
}

class _PageReservationState extends State<PageReservation> {
  final _formKey = GlobalKey<FormState>();
  final _prenom = TextEditingController();
  final _nom = TextEditingController();
  final _email = TextEditingController();
  final _telephone = TextEditingController();

  DateTime? _dateDebut;
  DateTime? _dateFin;
  int _adultes = 1;
  int _enfants = 0;
  Chambre? _chambre;
  final Set<ServiceHotel> _services = {};
  late Future<List<Chambre>> _chambres;

  static const _listeServices = [
    ServiceHotel('Petit-déjeuner', 5000, parNuit: true),
    ServiceHotel('Vue sur mer', 8000, parNuit: true),
    ServiceHotel('Accès spa', 10000),
    ServiceHotel('Navette aéroport', 15000),
  ];

  @override
  void initState() {
    super.initState();
    _chambres = ApiService.getChambres();
  }

  @override
  void dispose() {
    _prenom.dispose();
    _nom.dispose();
    _email.dispose();
    _telephone.dispose();
    super.dispose();
  }

  String _formater(DateTime? d) {
    if (d == null) return 'Choisir une date';
    String deux(int n) => n.toString().padLeft(2, '0');
    return '${deux(d.day)}/${deux(d.month)}/${d.year}';
  }

  Future<void> _choisirDate({required bool debut}) async {
    final maintenant = DateTime.now();
    final aujourdhui =
        DateTime(maintenant.year, maintenant.month, maintenant.day);
    // La date de fin est au minimum le lendemain de la date de début.
    final base = _dateDebut ?? aujourdhui;
    final premiere =
        debut ? aujourdhui : DateTime(base.year, base.month, base.day + 1);
    final actuelle = debut ? _dateDebut : _dateFin;

    final choix = await showDatePicker(
      context: context,
      initialDate: actuelle ?? premiere,
      firstDate: premiere,
      lastDate: DateTime(aujourdhui.year + 2, 12, 31),
    );
    if (choix == null || !mounted) return;

    setState(() {
      if (debut) {
        _dateDebut = choix;
        if (_dateFin != null && !_dateFin!.isAfter(choix)) _dateFin = null;
      } else {
        _dateFin = choix;
      }
    });
  }

  void _valider() {
    final formulaireValide = _formKey.currentState!.validate();
    String? erreur;
    if (_dateDebut == null || _dateFin == null) {
      erreur = 'Choisissez les dates du séjour.';
    } else if (_chambre == null) {
      erreur = 'Choisissez un type de chambre.';
    } else if (!formulaireValide) {
      erreur = 'Vérifiez vos informations.';
    }

    if (erreur != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(erreur)));
      return;
    }

    Navigator.pushNamed(
      context,
      Routeur.routeRecapitulatif,
      arguments: Reservation(
        dateDebut: _dateDebut!,
        dateFin: _dateFin!,
        adultes: _adultes,
        enfants: _enfants,
        chambre: _chambre!,
        services: _services.toList(),
        prenom: _prenom.text.trim(),
        nom: _nom.text.trim(),
        email: _email.text.trim(),
        telephone: _telephone.text.trim(),
      ),
    );
  }

  Widget _titre(String texte) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 8),
        child: Text(texte,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      );

  Widget _date(String libelle, DateTime? valeur, VoidCallback action) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.calendar_today),
        title: Text(libelle),
        subtitle: Text(_formater(valeur)),
        onTap: action,
      ),
    );
  }

  Widget _compteur(
      String libelle, int valeur, int minimum, ValueChanged<int> changer) {
    return Row(
      children: [
        Expanded(child: Text(libelle)),
        IconButton(
          tooltip: 'Retirer',
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: valeur > minimum ? () => changer(valeur - 1) : null,
        ),
        Text('$valeur', style: const TextStyle(fontSize: 16)),
        IconButton(
          tooltip: 'Ajouter',
          icon: const Icon(Icons.add_circle_outline),
          onPressed: valeur < 10 ? () => changer(valeur + 1) : null,
        ),
      ],
    );
  }

  Widget _champ(TextEditingController controleur, String libelle,
      TextInputType clavier, String? Function(String) verifier) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controleur,
        keyboardType: clavier,
        decoration: InputDecoration(
          labelText: libelle,
          border: const OutlineInputBorder(),
        ),
        validator: (v) => verifier((v ?? '').trim()),
      ),
    );
  }

  Widget _listeChambres() {
    return FutureBuilder<List<Chambre>>(
      future: _chambres,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Column(
            children: [
              const Text('Impossible de charger les chambres.'),
              TextButton(
                onPressed: () => setState(() {
                  _chambres = ApiService.getChambres();
                }),
                child: const Text('Réessayer'),
              ),
            ],
          );
        }
        return Column(
          children: [
            for (final c in snapshot.data!)
              Card(
                child: ListTile(
                  selected: _chambre?.nom == c.nom,
                  leading: Icon(_chambre?.nom == c.nom
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off),
                  title: Text(c.nom),
                  subtitle: Text('${c.prix} FCFA / nuit'),
                  onTap: () => setState(() => _chambre = c),
                ),
              ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Réservation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _titre('Durée du séjour'),
              _date('Date de début', _dateDebut,
                  () => _choisirDate(debut: true)),
              _date('Date de fin', _dateFin,
                  () => _choisirDate(debut: false)),

              _titre('Nombre de personnes'),
              // Minimum 1 adulte : au moins une personne est donc garantie.
              _compteur('Adultes', _adultes, 1,
                  (v) => setState(() => _adultes = v)),
              _compteur('Enfants', _enfants, 0,
                  (v) => setState(() => _enfants = v)),

              _titre('Type de chambre'),
              _listeChambres(),

              _titre('Privilèges et services'),
              for (final s in _listeServices)
                CheckboxListTile(
                  title: Text(s.nom),
                  subtitle: Text(
                      '${s.prix} FCFA${s.parNuit ? ' / nuit' : ''}'),
                  value: _services.contains(s),
                  onChanged: (coche) => setState(() {
                    coche == true ? _services.add(s) : _services.remove(s);
                  }),
                ),

              _titre('Vos informations'),
              _champ(_prenom, 'Prénom', TextInputType.name,
                  (v) => v.isEmpty ? 'Entrez votre prénom' : null),
              _champ(_nom, 'Nom', TextInputType.name,
                  (v) => v.isEmpty ? 'Entrez votre nom' : null),
              _champ(
                  _email,
                  'Email',
                  TextInputType.emailAddress,
                  (v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v)
                      ? null
                      : 'Email invalide'),
              _champ(
                  _telephone,
                  'Téléphone',
                  TextInputType.phone,
                  (v) => RegExp(r'^\+?\d{9,15}$')
                          .hasMatch(v.replaceAll(' ', ''))
                      ? null
                      : 'Numéro invalide (ex. 77 123 45 67)'),

              const SizedBox(height: 12),
              FilledButton(
                onPressed: _valider,
                child: const Text('Voir le récapitulatif'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
