import 'package:flutter/material.dart';
import 'package:app_hotel_nandite/utils/routeur.dart';

void main() {
  runApp(const MonAppliHotel());
}

class MonAppliHotel extends StatelessWidget {
  const MonAppliHotel({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

    debugShowCheckedModeBanner: false,
      
       title: 'Hotel Nandite',

       initialRoute: Routeur.routeAccueil,
       routes: Routeur.routes,
    );
  }
}