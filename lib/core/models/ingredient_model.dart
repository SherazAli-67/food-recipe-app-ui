class IngredientModel {
  final String id;
  final String name;
  final String image;
  final int quantity;

  const IngredientModel({required this.id, required this.name, required this.image, required this.quantity});

  IngredientModel copyWith({int? quantity}) => IngredientModel(id: id, name: name, image: image, quantity: quantity ?? this.quantity);
}
