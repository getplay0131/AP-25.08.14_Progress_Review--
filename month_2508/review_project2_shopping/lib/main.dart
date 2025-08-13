import 'package:flutter/material.dart';
import 'package:review_project2_shopping/screens/product_content_screen.dart';
import 'package:review_project2_shopping/screens/product_list_screen.dart';
import 'package:provider/provider.dart';
import 'package:review_project2_shopping/models/product.dart';
import 'package:review_project2_shopping/models/cartItem.dart';
import 'package:review_project2_shopping/models/cart_provider.dart';
import 'package:review_project2_shopping/screens/cart_screen.dart';

void main() {
  // 프로바이더 패키지를 사용해 상태 관라 객체를 앱에 주입하기 위한 코드
  // 앱 내 여러 위젯에서 CartProvider의 상태를 쉽게 접근하고 변경할 수 있도록 하기 위함
  // 프로바이더를 통해 상태 변경기 관련된 위젯들이 자동으로 변경(listen : true)일때만..
  // 전역적인 상태 관리 및 유아이와 데이터의 일관성 유지를 위한 구현

  // 프로바이더로 위젯 트리 상단에 감싸져야 한다. 즉 main() 함수에서 runApp() 호출 전에 프로바이더를 설정해야 한다.
  // ChangeNotifierProvider는 ChangeNotifier를 상속받은 CartProvider를 생성하고,
  // 이를 앱 전체에서 사용할 수 있도록 위젯 트리에 주입한다.
  // create: (context) => CartProvider(object: null) : CartProvider의 생성
  runApp(
    ChangeNotifierProvider<CartProvider>(
      create: (context) => CartProvider(object: null),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: "/",
        routes: {
          "/": (context) => ProductListScreen(),
          "/productContent": (context) => ProductContentScreen(),
          "/cart": (context) => const CartScreen(),
        },
      ),
    ),
  );
}
