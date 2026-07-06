import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/note.dart';
import 'add_note_screen.dart';
import 'edit_note_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DatabaseHelper databaseHelper = DatabaseHelper();

  List<Note> notes = [];
  List<Note> notesFiltrees = [];

  @override
  void initState() {
    super.initState();
    chargerNotes();
  }

  Future<void> chargerNotes() async {
    notes = await databaseHelper.getNotes();

    setState(() {
      notesFiltrees = List.from(notes);
    });
  }

  void rechercher(String texte) {
    setState(() {
      if (texte.isEmpty) {
        notesFiltrees = List.from(notes);
      } else {
        notesFiltrees = notes.where((note) {
          return note.titre
                  .toLowerCase()
                  .contains(texte.toLowerCase()) ||
              note.description
                  .toLowerCase()
                  .contains(texte.toLowerCase());
        }).toList();
      }
    });
  }

  Future<void> ouvrirAjout() async {
    final resultat = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddNoteScreen(),
      ),
    );

    if (resultat == true) {
      chargerNotes();
    }
  }

  Future<void> ouvrirEdition(Note note) async {
    final resultat = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditNoteScreen(note: note),
      ),
    );

    if (resultat == true) {
      chargerNotes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Notes"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: ouvrirAjout,
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          /// Barre de recherche
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              onChanged: rechercher,
              decoration: InputDecoration(
                hintText: "Rechercher une note...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          /// Liste
          Expanded(
            child: notesFiltrees.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.note_alt_outlined,
                          size: 90,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Aucune note enregistrée",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Cliquez sur + pour créer votre première note",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: chargerNotes,
                    child: ListView.builder(
                      padding: const EdgeInsets.only(bottom: 80),
                      itemCount: notesFiltrees.length,
                      itemBuilder: (context, index) {
                        final note = notesFiltrees[index];

                        return Card(
                          elevation: 5,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(15),

                            leading: CircleAvatar(
                              radius: 28,
                              backgroundColor: Colors.indigo.shade100,
                              child: const Icon(
                                Icons.description,
                                color: Colors.indigo,
                              ),
                            ),

                            title: Text(
                              note.titre,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                note.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),

                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              size: 18,
                            ),

                            onTap: () => ouvrirEdition(note),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}