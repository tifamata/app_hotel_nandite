import 'package:app_hotel_nandite/models/reservation.dart';
import 'package:flutter/material.dart';

// Page provisoire : à remplacer par celle du camarade chargé du récapitulatif.
class PageRecapitulatif extends StatelessWidget {
  const PageRecapitulatif({super.key});

  @override
  Widget build(BuildContext context) {
    final r = ModalRoute.of(context)!.settings.arguments as Reservation;

    return Scaffold(
      appBar: AppBar(title: const Text('Récapitulatif')),
      body: Center(
        child: Text(
          '${r.prenom} ${r.nom}\n'
          'Chambre ${r.chambre.nom}, ${r.nuits} nuit(s)\n'
          'Total : ${r.total} FCFA',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
