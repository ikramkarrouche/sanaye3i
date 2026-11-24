class Artisan {
  final int id;
  final String nom;
  final String metier;
  final String telephone;
  final String ville;
  final String quartier;
  final String description;

  Artisan({
    required this.id,
    required this.nom,
    required this.metier,
    required this.telephone,
    required this.ville,
    required this.quartier,
    required this.description,
  });

  factory Artisan.fromJson(Map<String, dynamic> json) {
    return Artisan(
      id: json['id'],
      nom: json['nom'],
      metier: json['metier'],
      telephone: json['telephone'],
      ville: json['ville'],
      quartier: json['quartier'],
      description: json['description'],
    );
  }
}