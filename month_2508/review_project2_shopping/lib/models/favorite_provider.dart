// lib/models/favorite_provider.dart
import 'package:flutter/material.dart';
import 'package:review_project2_shopping/utils/shared_prefs_util.dart';

class FavoriteProvider extends ChangeNotifier {
  final Set<String> _favoriteProductIds = {};

  FavoriteProvider() {
    _loadFavorites();
  }

  Set<String> get favoriteProductIds => _favoriteProductIds;

  bool isFavorite(String productId) => _favoriteProductIds.contains(productId);

  void toggleFavorite(String productId) {
    if (_favoriteProductIds.contains(productId)) {
      _favoriteProductIds.remove(productId);
    } else {
      _favoriteProductIds.add(productId);
    }
    _saveFavorites();
    notifyListeners();
  }

  Future<void> _saveFavorites() async {
    await SharedPrefsUtil.saveStringList(
      'favorite_products',
      _favoriteProductIds.toList(),
    );
  }

  Future<void> _loadFavorites() async {
    final list = await SharedPrefsUtil.loadStringList('favorite_products');
    _favoriteProductIds.clear();
    _favoriteProductIds.addAll(list);
    notifyListeners();
  }
}
