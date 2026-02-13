class Medicine {
  String name;
  String price;
  String image;
  String description;

  Medicine(
      {required this.name,
      required this.price,
      required this.image,
      required this.description});

  String get _name => name;
  String get _price => price;
  String get _imagePath => image;
  String get _description => description;

  // Convert Medicine object to a map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'image': image,
      'description': description,
    };
  }

  // Create a Medicine object from a map
  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      name: map['name'],
      price: map['price'],
      image: map['image'],
      description: map['description'],
    );
  }
}
