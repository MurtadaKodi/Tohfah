import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StoreProvider extends ChangeNotifier {
  final SharedPreferences _prefs;

  StoreProvider(this._prefs) {
    _loadFromPrefs();
  }

  static const String _favoritesKey = 'favorites';
  static const String _cartKey = 'cart';

  final List<String> _favorites = [];
  final Map<String, int> _cart = {};

  // حماية البيانات من التعديل الخارجي
  List<String> get favorites => List.unmodifiable(_favorites);

  Map<String, int> get cart => Map.unmodifiable(_cart);

  // إجمالي عدد القطع
  int get totalCartItems => _cart.values.fold(0, (sum, qty) => sum + qty);

  bool get isCartEmpty => _cart.isEmpty;

  // استرجاع البيانات المحفوظة
  void _loadFromPrefs() {
    _favorites.addAll(_prefs.getStringList(_favoritesKey) ?? []);

    final cartString = _prefs.getString(_cartKey);

    if (cartString != null) {
      try {
        final decoded = jsonDecode(cartString);

        if (decoded is Map<String, dynamic>) {
          decoded.forEach((id, quantity) {
            if (quantity is int && quantity > 0) {
              _cart[id] = quantity;
            }
          });
        }
      } catch (e) {
        debugPrint('Error loading cart: $e');
      }
    }
  }

  // المفضلة
  bool isFavorite(String productId) {
    return _favorites.contains(productId);
  }

  Future<void> toggleFavorite(String productId) async {
    if (isFavorite(productId)) {
      _favorites.remove(productId);
    } else {
      _favorites.add(productId);
    }

    notifyListeners();

    await _prefs.setStringList(_favoritesKey, List<String>.from(_favorites));
  }

  // كمية المنتج
  int quantityOf(String productId) {
    return _cart[productId] ?? 0;
  }

  // إضافة منتج أو زيادة الكمية
  Future<void> addToCart(String productId) async {
    _cart[productId] = quantityOf(productId) + 1;

    notifyListeners();
    await _saveCart();
  }

  // تقليل الكمية
  Future<void> decreaseQuantity(String productId) async {
    final quantity = quantityOf(productId);

    if (quantity == 0) return;

    if (quantity == 1) {
      _cart.remove(productId);
    } else {
      _cart[productId] = quantity - 1;
    }

    notifyListeners();
    await _saveCart();
  }

  // حذف المنتج بالكامل
  Future<void> removeFromCart(String productId) async {
    _cart.remove(productId);

    notifyListeners();
    await _saveCart();
  }

  // تفريغ السلة
  Future<void> clearCart() async {
    _cart.clear();

    notifyListeners();
    await _saveCart();
  }

  // حفظ السلة
  Future<void> _saveCart() async {
    await _prefs.setString(_cartKey, jsonEncode(_cart));
  }
}
