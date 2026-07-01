import 'package:flutter/material.dart';
import '../modele/redacteur.dart';
import '../services/database_manager.dart';

class RedacteurInterface extends StatefulWidget {
  @override
  _RedacteurInterfaceState createState() => _RedacteurInterfaceState();
}

class _RedacteurInterfaceState extends State<RedacteurInterface> {
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  final DatabaseManager dbManager = DatabaseManager();

  List<Redacteur> redacteurs = [];

  @override
  void initState() {
    super.initState();
    _chargerRedacteurs();
  }

  Future<void> _chargerRedacteurs() async {
    final data = await dbManager.getAllRedacteurs();
    setState(() {
      redacteurs = data;
    });
  }

  void _ajouterRedacteur() async {
  if (_nomController.text.isEmpty || _prenomController.text.isEmpty || _emailController.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Veuillez remplir tous les champs")),
    );
    return;
  }

  final redacteur = Redacteur.sansId(
    nom: _nomController.text,
    prenom: _prenomController.text,
    email: _emailController.text,
  );

  await dbManager.insertRedacteur(redacteur);

  _nomController.clear();
  _prenomController.clear();
  _emailController.clear();

  await _chargerRedacteurs(); // recharge la liste
}


  void _modifierRedacteur(Redacteur redacteur) {
    final nomCtrl = TextEditingController(text: redacteur.nom);
    final prenomCtrl = TextEditingController(text: redacteur.prenom);
    final emailCtrl = TextEditingController(text: redacteur.email);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Modifier rédacteur"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nomCtrl, decoration: InputDecoration(labelText: 'Nom')),
            TextField(controller: prenomCtrl, decoration: InputDecoration(labelText: 'Prénom')),
            TextField(controller: emailCtrl, decoration: InputDecoration(labelText: 'Email')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Annuler")),
          ElevatedButton(
            onPressed: () async {
              final updated = Redacteur(id: redacteur.id, nom: nomCtrl.text, prenom: prenomCtrl.text, email: emailCtrl.text);
              await dbManager.updateRedacteur(updated);
              Navigator.pop(context);
              _chargerRedacteurs();
            },
            child: Text("Enregistrer"),
          ),
        ],
      ),
    );
  }

  void _supprimerRedacteur(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Confirmation"),
        content: Text("Voulez-vous vraiment supprimer ce rédacteur ?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Annuler")),
          ElevatedButton(
            onPressed: () async {
              await dbManager.deleteRedacteur(id);
              Navigator.pop(context);
              _chargerRedacteurs();
            },
            child: Text("Supprimer"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gestion des rédacteurs")),
      body: Column(
        children: [
          TextField(controller: _nomController, decoration: InputDecoration(labelText: 'Nom')),
          TextField(controller: _prenomController, decoration: InputDecoration(labelText: 'Prénom')),
          TextField(controller: _emailController, decoration: InputDecoration(labelText: 'Email')),
          ElevatedButton.icon(onPressed: _ajouterRedacteur, icon: Icon(Icons.add), label: Text("Ajouter un rédacteur")),
          Expanded(
            child: ListView.builder(
              itemCount: redacteurs.length,
              itemBuilder: (context, index) {
                final r = redacteurs[index];
                return ListTile(
                  title: Text("${r.nom} ${r.prenom}"),
                  subtitle: Text(r.email),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(icon: Icon(Icons.edit), onPressed: () => _modifierRedacteur(r)),
                      IconButton(icon: Icon(Icons.delete), onPressed: () => _supprimerRedacteur(r.id!)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
