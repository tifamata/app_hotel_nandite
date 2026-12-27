import 'package:app_hotel_nandite/pages/page-chambre.dart';
import 'package:app_hotel_nandite/pages/page_accueil.dart';
import 'package:app_hotel_nandite/pages/page_contact.dart';
import 'package:app_hotel_nandite/pages/page_recapitulatif.dart';
import 'package:app_hotel_nandite/pages/page_reservation.dart';

abstract class Routeur {
 
  static const String routeAccueil = '/page-accueil';
  static const String routeChambre = '/page-chambre';
  static const String routeReservation = '/page-reservation';
  static const String routeContact = '/page-contact';
  static const String routeRecapitulatif = '/page-recapitulatif';

  static final routes = {
    routeAccueil: (context) => PageAccueil(),
    routeChambre: (context) => PageChambre(),
    routeReservation: (context) => PageReservation(),
    routeContact: (context) => PageContact(),
    routeRecapitulatif: (context) => PageRecapitulatif(),
    
  };
}