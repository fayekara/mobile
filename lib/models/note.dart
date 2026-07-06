class Note {
  int? id;
  String titre;
  String description;

  Note({
    this.id,
    required this.titre,
    required this.description,
  });

  // Convertir un objet Note en Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titre': titre,
      'description': description,
    };
  }

  // Convertir une Map en objet Note
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      titre: map['titre'],
      description: map['description'],
    );
  }
}