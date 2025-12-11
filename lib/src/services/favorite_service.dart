import 'dart:convert';
import '../config/models/products/product_models.dart';
import '../utils/cache.dart';
import '../utils/logger.dart';

class FavoriteService {
  final Cache<String>? _dataCache;
  final Logger _logger;

  FavoriteService({Cache<String>? dataCache, Logger? logger})
      : _dataCache = dataCache,
        _logger = logger ?? Logger();

  Future<List<Product>> getFavorites() async {
    final savedFavorites = await _dataCache?.get("favoriteItems");
    if (savedFavorites == null) return <Product>[];

    final data = jsonDecode(savedFavorites);
    return (data as List)
        .map((item) => Product.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<Map<String, dynamic>> addFavorite(Product product) async {
    try {
      final favorites = await getFavorites();
      if (!favorites.any((p) => p.id == product.id)) {
        favorites.add(product);
        await _dataCache?.set("favoriteItems", jsonEncode(favorites));
      }
      return {"status": true, "message": "Item added to favorites"};
    } catch (e) {
      _logger.error("FavoriteService → addFavorite() failed: $e");
      return {"status": false, "message": "Failed to add item to favorites"};
    }
  }

  Future<Map<String, dynamic>> removeFavorite(int productId) async {
    try {
      final favorites = await getFavorites();
      favorites.removeWhere((p) => p.id == productId);
      await _dataCache?.set("favoriteItems", jsonEncode(favorites));
      return {"status": true, "message": "Item removed from favorites"};
    } catch (e) {
      _logger.error("FavoriteService → removeFavorite() failed: $e");
      return {"status": false, "message": "Failed to remove item from favorites"};
    }
  }

  Future<bool> isFavorite(int productId) async {
    final favorites = await getFavorites();
    return favorites.any((p) => p.id == productId);
  }

  Future<void> clearFavorites() async {
    await _dataCache?.remove("favoriteItems");
  }
}