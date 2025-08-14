import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:review_project2_shopping/models/product.dart';
import 'package:review_project2_shopping/models/cartItem.dart';
import 'package:review_project2_shopping/models/cart_provider.dart';

class ProductContentScreen extends StatelessWidget {
  const ProductContentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final product? item = args?['product'] as product?;

    if (item == null) {
      return const Scaffold(body: Center(child: Text('상품 정보가 없습니다.')));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('상품 상세'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Consumer<CartProvider>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text("${cart.itemCount}"),
                  child: IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.pushNamed(context, '/cart');
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    // 상품 정보 영역
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              item.productName ?? '',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(item.description ?? ''),
                            const SizedBox(height: 12),
                            Text('가격: ₩${item.price}'),
                            Text('재고: ${item.stock}'),
                            Text('카테고리: ${item.categoryType?.name ?? ''}'),
                          ],
                        ),
                      ),
                    ),
                    // 장바구니 추가 버튼
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: ElevatedButton(
                        onPressed: () {
                          final cartItem = CartItem(
                            productId: item.productId ?? '',
                            productName: item.productName ?? '',
                            price: item.price ?? 0,
                            quantity: 1,
                            categoryType:
                                item.categoryType ?? category.ELECTRONICS,
                            imageUrl: item.imageUrl,
                            description: item.description,
                          );
                          Provider.of<CartProvider>(
                            context,
                            listen: false,
                          ).addItem(cartItem);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('장바구니에 추가되었습니다.')),
                          );
                        },
                        // 해당 상품이 장바구니에 존재 유무시 버튼 색의 차이 설정
                        child: Text(
                          Provider.of<CartProvider>(
                                context,
                              ).containsItem(item.productId ?? '')
                              ? '장바구니에 있음'
                              : '장바구니에 추가',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Provider.of<CartProvider>(
                                context,
                              ).containsItem(item.productId ?? '')
                              ? Colors.grey
                              : Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
