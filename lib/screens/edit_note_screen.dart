import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/note.dart';

class EditNoteScreen extends StatefulWidget {
  final Note note;

  const EditNoteScreen({
    super.key,
    required this.note,
  });

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {

  late TextEditingController titreController;
  late TextEditingController descriptionController;

  final DatabaseHelper databaseHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();

    titreController =
        TextEditingController(text: widget.note.titre);

    descriptionController =
        TextEditingController(text: widget.note.description);
  }

  Future<void> modifierNote() async {

    if (titreController.text.isEmpty ||
        descriptionController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Veuillez remplir tous les champs"),
        ),
      );

      return;
    }

    Note nouvelleNote = Note(
      id: widget.note.id,
      titre: titreController.text,
      description: descriptionController.text,
    );

    await databaseHelper.updateNote(nouvelleNote);

    Navigator.pop(context, true);
  }

 Future<void> supprimerNote() async {

  bool? confirmation = await showDialog(

    context: context,

    builder: (_) => AlertDialog(

      title: const Text("Confirmation"),

      content: const Text(
        "Voulez-vous vraiment supprimer cette note ?",
      ),

      actions: [

        TextButton(

          onPressed: () {
            Navigator.pop(context, false);
          },

          child: const Text("Annuler"),

        ),

        ElevatedButton(

          onPressed: () {
            Navigator.pop(context, true);
          },

          child: const Text("Supprimer"),

        ),

      ],
    ),
  );

  if (confirmation == true) {

    await databaseHelper.deleteNote(widget.note.id!);

    Navigator.pop(context, true);

  }

}

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Modifier la note"),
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

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: modifierNote,
                child: const Text("Modifier"),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                icon: const Icon(Icons.delete),
                label: const Text("Supprimer"),
                onPressed: supprimerNote,
              ),
            )

          ],
        ),
      ),
    );
  }
}