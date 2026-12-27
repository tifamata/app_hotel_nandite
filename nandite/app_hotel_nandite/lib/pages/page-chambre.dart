import 'package:flutter/material.dart';

class PageChambre extends StatefulWidget {
  const PageChambre({super.key});

  @override
  State<PageChambre> createState() => _PageChambreState();
}

class _PageChambreState extends State<PageChambre> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            //Retour a laccueil
            Align(
              alignment: Alignment.topLeft,
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/page-accueil',
                  (route) => false,
                );
              },
            ),
            ),
            //Titre de la page
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              child: const Text(
                "Decouvrez nos chambres",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),
            ),

            Row(
              children: [
                //Chambre standard
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(10),

                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/image_chambre_standard.png'),
                        fit: BoxFit.cover,
                      ),
                    ),

                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 15,
                          left: 10,
                          child: Text(
                            "Chambre standard",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                //Chambre superieure
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(10),

                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/image_chambre_superieure.jpg'),
                        fit: BoxFit.cover,
                        ),
                    ),

                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 15,
                          left: 10,
                          child: Text(
                            "Chambre superieure",
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold,),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Row(
              children: [
                //Suite avec terrasse
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(10),

                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/image_suite_terrasse.jpg'),
                        fit: BoxFit.cover,
                        ),
                    ),

                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 15,
                          left: 10,
                          child: Text("Suite avec terrasse",
                          style: TextStyle(
                            color: Colors.white, 
                            fontSize: 18, 
                            fontWeight: FontWeight.bold,
                            ),
                            ),
                        ),
                      ],
                    ),
                  ),
                ),

                //Suite avec Junior
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(10),

                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/image_suite_junior.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),

                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 15,
                          left: 10,
                          child: Text(
                            "Suite junior",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Row(
              children: [
                //Suite Superieure
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(10),

                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/image_suite_superieure.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),

                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 15,
                          left: 10,
                          child: Text(
                            "Suite superieure",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),

                //Suite nuptiale
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(10),

                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/image_suite_nuptiale.jpg'),
                        fit: BoxFit.cover,
                        ),
                    ),

                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 15,
                          left: 10,
                          child: Text(
                            "Suite nuptiale",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Row(
              children: [
                //Suite accessible aux personnes a mobilite reduite
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(10),

                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/image_suite_mobilite.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),

                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 15,
                          left: 10,
                          child: Text(
                            "Suite accessible aux personnes a mobilite reduite",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
