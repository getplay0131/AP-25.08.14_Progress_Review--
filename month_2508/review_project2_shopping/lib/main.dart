// 25-08-15
// TODO : 주석으로 기능과 로직 정리 후 그날 투두 진행하기.
// ## 🎯 Day X 개념 정리
//
// ### 📚 핵심 개념 3가지
// 1. [개념1]: 정의 + 활용법 + 주의점
// 2. [개념2]: 다른 개념과의 차이점 + 선택 기준
// 3. [개념3]: 실무 적용 시나리오
//
// ### 🔍 코드 패턴 분석
// - 반복되는 패턴들 추출
// - 개선 가능한 부분 식별
//
// ### 💭 연결성 사고
// - 이전 개념들과의 관계
// - 다음 단계 예상 연결점
//
// ### 🎯 실전 응용 시나리오
// - 이 개념들을 다른 프로젝트에서 어떻게 쓸까?
import 'package:flutter/material.dart';
import 'package:review_project2_shopping/screens/product_content_screen.dart';
import 'package:review_project2_shopping/screens/product_list_screen.dart';
import 'package:provider/provider.dart';
import 'package:review_project2_shopping/models/product.dart';
import 'package:review_project2_shopping/models/cartItem.dart';
import 'package:review_project2_shopping/models/cart_provider.dart';
import 'package:review_project2_shopping/screens/cart_screen.dart';
import 'package:review_project2_shopping/models/favorite_provider.dart';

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
    MultiProvider(
      providers: [
        ChangeNotifierProvider<CartProvider>(
          create: (context) => CartProvider(object: null),
        ),
        ChangeNotifierProvider<FavoriteProvider>(
          create: (context) => FavoriteProvider(),
        ),
      ],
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
