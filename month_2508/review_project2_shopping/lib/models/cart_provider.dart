import 'package:flutter/material.dart';
import 'package:review_project2_shopping/models/cartItem.dart';
import 'dart:convert';
import 'package:review_project2_shopping/utils/shared_prefs_util.dart';

// 상태 객체 : ChangeNotifier를 상속
class CartProvider extends ChangeNotifier {
  CartProvider({required this.object}) {
    reloadCart(); // 생성자에서 SharedPreferences 로딩
  }

  final dynamic object;

  List<CartItem> _cartItems = []; // 장바구니 아이템 목록
  bool _isLoading = true; // SharedPreferences 로딩 상태

  // 장바구니의 상품 추가
  void addItem(CartItem item) {
    final existingItemIndex = _cartItems.indexWhere(
      (cartItem) => cartItem.productId == item.productId,
    );
    if (existingItemIndex >= 0) {
      _cartItems[existingItemIndex].increment();
    } else {
      _cartItems.add(item);
    }
    _saveCart();
    notifyListeners();
  }

  // 장바구니 상품 제거
  void removeItem(String productId) {
    _cartItems.removeWhere((cartItem) => cartItem.productId == productId);
    _saveCart();
    notifyListeners();
  }

  // 장바구니 수량 변경
  void updateItemQuantity(String productId, int quantity) {
    final existingItemIndex = _cartItems.indexWhere(
      (cartItem) => cartItem.productId == productId,
    );
    if (existingItemIndex >= 0 && quantity > 0) {
      _cartItems[existingItemIndex].quantity = quantity;
      _saveCart();
      notifyListeners();
    } else if (existingItemIndex >= 0 && quantity <= 0) {
      removeItem(productId);
    }
  }

  // 장바구니 아이템 목록 반환
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);

  // 장바구니 총 금액 계산
  int get totalAmount {
    return _cartItems.fold(0, (total, item) => total + item.totalPrice);
  }

  // 장바구니 총 아이템 개수 반환
  int get itemCount {
    return _cartItems.length;
  }

  // 상품 아이디 통한 장바구니 내에 아이템 조회
  bool containsItem(String productId) {
    return _cartItems.any((cartItem) => cartItem.productId == productId);
  }

  // SharedPreferences 로딩 상태 반환
  bool get isLoading => _isLoading;

  // SharedPreferences 저장
  Future<void> _saveCart() async {
    final cartJson = jsonEncode(_cartItems.map((e) => e.toJson()).toList());
    await SharedPrefsUtil.saveString('cart_items', cartJson);
  }

  // SharedPreferences 불러오기 + 로딩 상태 관리
  Future<void> _loadCart() async {
    _isLoading = true;
    notifyListeners();
    final cartJson = await SharedPrefsUtil.loadString('cart_items');
    final decoded = SharedPrefsUtil.decodeJson(cartJson);
    if (decoded is List) {
      try {
        _cartItems = decoded.map((e) => CartItem.fromJson(e)).toList();
      } catch (e) {
        _cartItems = [];
      }
    } else {
      _cartItems = [];
    }
    _isLoading = false;
    notifyListeners();
  }

  // 외부에서 강제로 다시 불러올 수 있도록 public 메서드
  Future<void> reloadCart() async {
    await _loadCart();
  }
}
