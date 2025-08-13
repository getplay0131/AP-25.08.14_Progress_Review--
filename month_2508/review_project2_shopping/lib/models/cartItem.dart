import 'package:review_project2_shopping/models/product.dart';

class CartItem {
  final String productId;
  final String productName;
  final int price;
  int quantity;
  final String? imageUrl;
  final String? description;
  final category categoryType;

  CartItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.categoryType,
    this.imageUrl,
    this.description,
  });

  // 총 금액 계산
  int get totalPrice => price * quantity;

  // 수량 증가
  void increment() {
    quantity += 1;
  }

  // 수량 감소 (최소 1)
  void decrement() {
    if (quantity > 1) {
      quantity -= 1;
    }
  }
}
