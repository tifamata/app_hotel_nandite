import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //pas d appbar pour la page d accueil
      body: SingleChildScrollView(
        child: Column(
          children: [
            //Image avec menu
            Container(
              width: double.infinity,
              height: 730,

              child: Stack(
                children: [
                  //Image en arrière plan
                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/image_fond_hotel.jpeg',
                      fit: BoxFit.cover,
                    ),
                  ),

                  //Menu sur l image
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,

                    child: SafeArea(
                      bottom: false,
                      child: Container(
                        color: Colors.black.withOpacity(0.5),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                          children: [
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                'Accueil',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/page-chambre');
                              },
                              child: const Text(
                                'Chambres',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                'Réservations',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                'Contact',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // PARTIE INFERIEURE SANS IMAGE
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.white,

              child: const Center(child: Text('Dal akk jamm Hotel Nandite')),
            ),
          ],
        ),
      ),
    );
  }
}
