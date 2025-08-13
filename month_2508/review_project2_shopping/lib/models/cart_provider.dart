import 'package:flutter/material.dart';
import 'package:review_project2_shopping/models/cartItem.dart';

// 상태 객체 : ChangeNotifier를 상속
class CartProvider extends ChangeNotifier {
  CartProvider({required this.object});

  final dynamic object;

  List<CartItem> _cartItems = []; // 장바구니 아이템 목록

  // 장바구니의 상품 추가
  void addItem(CartItem item) {
    // 이미 장바구니에 있는 상품이면 수량만 증가
    final existingItemIndex = _cartItems.indexWhere(
      (cartItem) => cartItem.productId == item.productId,
    );
    if (existingItemIndex >= 0) {
      _cartItems[existingItemIndex].increment(); // 수량 증가
    } else {
      _cartItems.add(item); // 새로운 아이템 추가
    }
    notifyListeners(); // 상태 변경 알림 > 유아이에 상태 변경을 반영
  }

  // 장바구니 상품 제거
  void removeItem(String productId) {
    _cartItems.removeWhere((cartItem) => cartItem.productId == productId);
    notifyListeners(); // 상태 변경 알림 > 체인지노티파이어를 구독하는 모든 위젯이 리빌드 되어 변경된 값을 반영한다.
  }

  // 장바구니 수량 변경
  void updateItemQuantity(String productId, int quantity) {
    final existingItemIndex = _cartItems.indexWhere(
      (cartItem) => cartItem.productId == productId,
    );
    if (existingItemIndex >= 0 && quantity > 0) {
      _cartItems[existingItemIndex].quantity = quantity; // 수량 업데이트
      notifyListeners(); // 상태 변경 알림
    } else if (existingItemIndex >= 0 && quantity <= 0) {
      removeItem(productId); // 수량이 0 이하이면 아이템 제거
    }
  }

  // 장바구니 아이템 목록 반환
  List<CartItem> get cartItems => List.unmodifiable(
    _cartItems,
  ); // unmodifiable : 변경 불가한 복사본 반환 > 원본 데이터를 보호하여 무결성 유지를 위해 사용

  // 장바구니 총 금액 계산
  int get totalAmount {
    return _cartItems.fold(
      0,
      (total, item) => total + item.totalPrice,
    ); // 폴드를 사용해 계산을 누적하여 총액 계산 > 토탈의 아이템의 가격을 더하면서 총액 계싼
  }

  // 장바구니 총 아이템 개수 반환
  int get itemCount {
    return _cartItems.length; // 아이템 개수 반환
  }

  // 상품 아이디 통한 장바구니 내에 아이템 조회 > 불리언 값으로 반환
  bool containsItem(String productId) {
    return _cartItems.any((cartItem) => cartItem.productId == productId);
  }

  static CartProvider of(BuildContext context) {
    // Provider 패키지 사용 시 아래와 같이 접근
    // return Provider.of<CartProvider>(context, listen: false);
    // 만약 InheritedWidget을 직접 구현할 경우 별도 구현 필요
    throw UnimplementedError('Provider 패키지를 사용하거나 InheritedWidget을 구현하세요.');
  }
}
