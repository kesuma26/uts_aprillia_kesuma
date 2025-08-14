import 'package:flutter/material.dart';
import 'models/menu.dart';
import 'models/order.dart';

class AppData extends ChangeNotifier {
  final List<MenuItem> _menuItems = [
    MenuItem(
      id: '1',
      name: 'Nasi Goreng',
      price: 25000,
      imagePath: 'assets/images/nasi_goreng.jpg',
    ),
    MenuItem(
      id: '2',
      name: 'Mie Goreng',
      price: 20000,
      imagePath: 'assets/images/mie_goreng.jpg',
    ),
    MenuItem(
      id: '3',
      name: 'Ayam Bakar',
      price: 30000,
      imagePath: 'assets/images/ayam_bakar.jpg',
    ),
    MenuItem(
      id: '4',
      name: 'Sate Ayam',
      price: 28000,
      imagePath: 'assets/images/sate_ayam.jpg',
    ),
    MenuItem(
      id: '5',
      name: 'Gado-gado',
      price: 22000,
      imagePath: 'assets/images/gado_gado.jpg',
    ),
    MenuItem(
      id: '6',
      name: 'Es Teh',
      price: 8000,
      imagePath: 'assets/images/es_teh.jpg',
      category: 'Drink',
    ),
  ];

  final List<OrderItem> _orderItems = [];

  List<MenuItem> get menuItems => _menuItems;
  List<OrderItem> get orderItems => _orderItems;

  int get totalOrderItems => _orderItems.fold(0, (sum, item) => sum + item.quantity);
  double get totalOrderPrice => _orderItems.fold(0, (sum, item) => sum + item.totalPrice);

  void addToOrder(MenuItem menuItem) {
    final existingIndex = _orderItems.indexWhere((item) => item.menuId == menuItem.id);
    
    if (existingIndex >= 0) {
      _orderItems[existingIndex].quantity++;
    } else {
      _orderItems.add(OrderItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        menuId: menuItem.id,
        name: menuItem.name,
        price: menuItem.price,
        imagePath: menuItem.imagePath,
      ));
    }
    notifyListeners();
  }

  void removeFromOrder(String orderId) {
    _orderItems.removeWhere((item) => item.id == orderId);
    notifyListeners();
  }

  void updateQuantity(String orderId, int newQuantity) {
    final index = _orderItems.indexWhere((item) => item.id == orderId);
    if (index >= 0) {
      _orderItems[index].quantity = newQuantity;
      if (_orderItems[index].quantity <= 0) {
        removeFromOrder(orderId);
      }
      notifyListeners();
    }
  }

  void clearOrder() {
    _orderItems.clear();
    notifyListeners();
  }
}