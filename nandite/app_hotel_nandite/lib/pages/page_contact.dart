import 'package:flutter/material.dart';

class PageContact extends StatefulWidget {
  const PageContact({super.key});

  @override
  State<PageContact> createState() => _PageContactState();
}

class _PageContactState extends State<PageContact> {
  final _nomController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nomController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _envoyer() {
    final nom = _nomController.text.trim();
    final message = _messageController.text.trim();
    String retour;

    if (nom.isEmpty || message.isEmpty) {
      retour = 'Veuillez remplir les deux champs.';
    } else {
      retour = 'Merci $nom, votre message est prêt.';
      _nomController.clear();
      _messageController.clear();
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(retour)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact'), centerTitle: true),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/Terrasse tropicale de l’Hôtel Nandité.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.5),
              BlendMode.srcATop,
            ),
        ),
        ),
      
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.phone),
                  title: Text('Téléphone'),
                  subtitle: Text('+221 33 824 56 78'),
                ),
                ListTile(
                  leading: Icon(Icons.email),
                  title: Text('Email'),
                  subtitle: Text('service.client@hotel-nandite.com'),
                ),
                ListTile(
                  leading: Icon(Icons.location_on),
                  title: Text('Adresse'),
                  subtitle: Text('Rue Bellair, 750 Nakhanté'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Écrivez-nous',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nomController,
            decoration: const InputDecoration(
              labelText: 'Votre nom',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _messageController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Votre message',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _envoyer,
            child: const Text('Envoyer'),
          ),
        ],
      ),
      )
    );
  }
}