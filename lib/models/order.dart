class OrderItem {
  final String id;
  final String menuId;
  final String name;
  final double price;
  final String imagePath;
  int quantity;

  OrderItem({
    required this.id,
    required this.menuId,
    required this.name,
    required this.price,
    required this.imagePath,
    this.quantity = 1,
  });

  double get totalPrice => price * quantity;
}