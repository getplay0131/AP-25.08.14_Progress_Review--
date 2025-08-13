// 상품 목록 화면
import 'package:flutter/material.dart';
import 'package:review_project2_shopping/models/cart_provider.dart';
import 'package:review_project2_shopping/models/product.dart';
import 'package:provider/provider.dart';
import 'package:review_project2_shopping/models/cartItem.dart';
import 'package:review_project2_shopping/screens/product_content_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({Key? key}) : super(key: key);

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  // 카테고리 한글 변환 맵
  final Map<category, String> categoryKor = {
    category.ELECTRONICS: '전자제품',
    category.CLOTHING: '의류',
    category.HOME: '홈',
    category.BEAUTY: '뷰티',
    category.SPORTS: '스포츠',
    category.TOYS: '장난감',
  };

  // 필드
  List<product> productList = [];
  List<product> filteredList = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _searchController = TextEditingController();
  String _errorMessage = '';
  category? selectedCategory;

  // 널에이블 대비 임시 프로덕트
  product tempProduct = product(
    productId: '000',
    productName: '임시 상품',
    price: 0,
    stock: 0,
    description: '임시 상품 설명',
    categoryType: category.ELECTRONICS,
  );

  product product1 = product(
    productId: '001',
    productName: '상품1',
    price: 10000,
    stock: 50,
    description: '상품1 설명',
    categoryType: category.CLOTHING,
  );

  product product2 = product(
    productId: '002',
    productName: '상품2',
    price: 20000,
    stock: 30,
    description: '상품2 설명',
    categoryType: category.HOME,
  );
  product product3 = product(
    productId: '003',
    productName: '상품3',
    price: 30000,
    stock: 20,
    description: '상품3 설명',
    categoryType: category.BEAUTY,
  );

  @override
  void initState() {
    super.initState();
    _debugFlow('initState 호출됨');
    productList.addAll([product1, product2, product3]);
    filteredList = List.from(productList);
    _debugValue('초기 productList', productList);
  }

  // 흐름 파악용 디버깅 함수
  void _debugFlow(String message) {
    debugPrint('[FLOW] $message');
  }

  // 값 확인용 디버깅 함수
  void _debugValue(String label, Object? value) {
    debugPrint('[VALUE] $label: ${value}');
  }

  // 검색어 유효성 검증 메서드
  bool validateSearch(String keyword) {
    _debugFlow('validateSearch 호출됨');
    return keyword.trim().length >= 2;
  }

  // 검색 및 필터링 실행 메서드 (이름, 설명, 가격, 카테고리(영문/한글) 포함)
  void performSearch() {
    _debugFlow('performSearch 호출됨');
    String keyword = _searchController.text.trim();
    _debugValue('검색어', keyword);

    List<product> baseList = selectedCategory == null
        ? productList
        : productList.where((p) => p.categoryType == selectedCategory).toList();

    if (validateSearch(keyword)) {
      setState(() {
        _errorMessage = '';
        filteredList = baseList.where((p) {
          final name = (p.productName ?? '').toLowerCase();
          final desc = (p.description ?? '').toLowerCase();
          final priceStr = (p.price ?? 0).toString();
          final categoryEng = (p.categoryType?.name ?? '').toLowerCase();
          final categoryKorStr = categoryKor[p.categoryType] ?? '';
          final keywordLower = keyword.toLowerCase();

          return name.contains(keywordLower) ||
              desc.contains(keywordLower) ||
              priceStr.contains(keywordLower) ||
              categoryEng.contains(keywordLower) ||
              categoryKorStr.contains(keyword);
        }).toList();
        _debugValue('검색 결과 filteredList', filteredList);

        if (filteredList.isEmpty) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('검색 결과가 없습니다.')));
        }
      });
    } else {
      setState(() {
        _errorMessage = '검색어를 2글자 이상 입력해주세요.';
        filteredList = baseList;
        _debugFlow('검색어 유효성 실패');
      });
    }
  }

  // 카테고리 필터 chip 위젯
  Widget buildCategoryChips() {
    return Wrap(
      spacing: 8,
      children: category.values.map((cat) {
        return ChoiceChip(
          label: Text(categoryKor[cat]!),
          selected: selectedCategory == cat,
          onSelected: (selected) {
            setState(() {
              selectedCategory = selected ? cat : null;
              // 카테고리만 필터링, 검색어 있으면 검색도 적용
              if (_searchController.text.trim().isNotEmpty &&
                  validateSearch(_searchController.text.trim())) {
                performSearch();
              } else {
                filteredList = selectedCategory == null
                    ? List.from(productList)
                    : productList
                          .where((p) => p.categoryType == selectedCategory)
                          .toList();
              }
            });
          },
        );
      }).toList(),
    );
  }

  // 검색 폼 반환 메서드
  Widget buildSearchForm() {
    _debugFlow('buildSearchForm 호출됨');
    return Form(
      key: _formKey,
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: '상품 검색 (이름, 설명, 가격, 카테고리)',
                border: OutlineInputBorder(),
              ),
              onFieldSubmitted: (_) => performSearch(),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: performSearch,
              child: const Text('검색'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _debugFlow('build 호출됨');
    return Scaffold(
      appBar: AppBar(
        title: const Text('상품 목록'),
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildSearchForm(),
                const SizedBox(height: 12),
                buildCategoryChips(),
                if (_errorMessage.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      _errorMessage,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: filteredList.isEmpty
                ? Center(
                    child: Text(
                      '검색 결과가 없습니다.',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                : GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) {
                      final item = filteredList[index].productId == null
                          ? tempProduct
                          : filteredList[index];
                      return Card(
                        margin: const EdgeInsets.all(4),
                        elevation: 2,
                        child: InkWell(
                          // 추후 개선 필요. 리스트를 넘기는게 아닌 해당 상품 상세보기 화면으로 이동하는 것
                          onTap: () => navigateToProductContentScreen(
                            filteredList,
                            index,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item.productName ?? '',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  item.description ?? '',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 12),
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    height: double.infinity,
                                    color: Colors.grey[300],
                                    alignment: Alignment.center,
                                    child: const Text(
                                      '사진 추가 예정',
                                      style: TextStyle(
                                        color: Colors.black54,
                                        fontSize: 12,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                                Text(
                                  '₩${item.price}',
                                  style: const TextStyle(color: Colors.green),
                                ),
                                Text(
                                  '재고: ${item.stock}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                                Text(
                                  '카테고리: ${categoryKor[item.categoryType] ?? ''}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    cacheExtent: 1000,
                  ),
          ),
        ],
      ),
    );
  }

  // 프로덕트 상세 스크린으로 이동하는 네비게이터 함수
  void navigateToProductContentScreen(List<product> products, int index) {
    _debugFlow('navigateToProductContentScreen 호출됨');
    _debugValue('선택된 상품', products[index]);
    Navigator.pushNamed(
      context,
      '/productContent',
      arguments: {'products': products, 'index': index},
    );
  }
}
