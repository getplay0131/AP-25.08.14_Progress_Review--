import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:review_project2_shopping/models/product.dart';
import 'package:review_project2_shopping/models/cartItem.dart';
import 'package:review_project2_shopping/models/cart_provider.dart';

class ProductContentScreen extends StatefulWidget {
  const ProductContentScreen({Key? key}) : super(key: key);

  @override
  State<ProductContentScreen> createState() => _ProductContentScreenState();
}

class _ProductContentScreenState extends State<ProductContentScreen> {
  late List<product> products;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    if (args != null && args['products'] is List<product>) {
      products = args['products'] as List<product>;
    } else {
      products = [];
    }
  }

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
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
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final item = products[index];
            return Card(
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
                        children: [
                          Text(
                            item.productName ?? '',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(item.description ?? ''),
                          const SizedBox(height: 8),
                          Text('가격: ₩${item.price}'),
                          Text('재고: ${item.stock}'),
                          Text('카테고리: ${item.categoryType?.name ?? ''}'),
                        ],
                      ),
                    ),
                  ),
                  // 장바구니 추가 버튼
                  Column(
                    children: [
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
                            // 네비게이터를 통한 장바구니 화면으로 이동
                            Navigator.pushNamed(context, '/cart');
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('장바구니에 추가되었습니다.')),
                            );
                          },
                          child: const Text('장바구니에 추가'),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // 작업 필요!
                      // Consumer<CartProvider>(
                      //   builder: (context,cart,child){
                      //     return ElevatedButton(onPressed: (){
                      //     //   다이어로그를 통해 선택을 받고 확인 버튼을 클릭시
                      //     }, child: Text(cart.containsItem(item.productId ?? '')
                      //         ? '장바구니에 담겼어요!'
                      //         : '장바구니에 없어요!'));
                      //   },
                      // )
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
