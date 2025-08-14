class MenuItem {
  final String id;
  final String name;
  final double price;
  final String imagePath;
  final String category;

  MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
    this.category = 'Food',
  });
}