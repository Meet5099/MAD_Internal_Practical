class TouristPlace {
  final int? id;
  final String name;
  final String description;
  final String location;
  final double price;

  TouristPlace({
    this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'location': location,
      'price': price,
    };
  }

  factory TouristPlace.fromMap(Map<String, dynamic> map) {
    return TouristPlace(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      location: map['location'],
      price: map['price'],
    );
  }
}