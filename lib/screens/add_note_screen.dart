import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/note.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {

  final TextEditingController titreController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  final DatabaseHelper databaseHelper = DatabaseHelper();

  Future<void> enregistrerNote() async {

  print("Bouton Enregistrer cliqué");

  if (titreController.text.isEmpty ||
      descriptionController.text.isEmpty) {

    print("Champs vides");

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Veuillez remplir tous les champs"),
      ),
    );

    return;
  }

  print("Création de la note");

  Note note = Note(
    titre: titreController.text,
    description: descriptionController.text,
  );

  print("Insertion dans SQLite");

  await databaseHelper.insertNote(note);

  print("Insertion terminée");

  Navigator.pop(context, true);
}
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Nouvelle note"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(
              controller: titreController,
              decoration: const InputDecoration(
                labelText: "Titre",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: descriptionController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: enregistrerNote,
                child: const Text("Enregistrer"),
              ),
            )

          ],
        ),
      ),
    );
  }
}