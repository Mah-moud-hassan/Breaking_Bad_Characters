class Character {
  late final int id;
  late final String name;
  late final String status;
  late final String species;
  late final String gender;
  late final String image;
  late final String location;

  Character({
    required this.location,
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.image,
  });

  Character.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
    species = json['species'];
    gender = json['gender'];
    image = json['image'];
    location = json["location"]["name"];
  }
}
