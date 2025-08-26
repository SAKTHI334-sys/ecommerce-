import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartProduct extends ChangeNotifier {
  List<Map<String, dynamic>> cartProduct = [];
  List<Map<String, dynamic>> get cartList => cartProduct;

  CartProduct() {
    loadCart();
  }

  // Load cart from SharedPreferences
  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("cart");
    if (data != null) {
      cartProduct = List<Map<String, dynamic>>.from(json.decode(data));
      notifyListeners();
    }
  }

  // Save cart to SharedPreferences
  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("cart", json.encode(cartProduct));
  }

  // Add product to cart
  bool addToCart(Map<String, dynamic> oneProduct) {
    for (var x in cartProduct) {
      if (x["id"] == oneProduct["id"]) {
        x["quantity"] = (x["quantity"] ?? 1) + (oneProduct["quantity"] ?? 1);
        _saveCart();
        notifyListeners();
        return true;
      }
    }
    cartProduct.add(oneProduct);
    _saveCart();
    notifyListeners();
    return false;
  }

  // Remove product from cart
  void removeCart(Map<String, dynamic> value) {
    cartProduct.remove(value);
    _saveCart();
    notifyListeners();
  }

  // Clear all items in cart
  void clearCart() {
    cartProduct.clear();
    _saveCart();
    notifyListeners();
  }
}

class WishlistProvider extends ChangeNotifier {
  List<Map<String, dynamic>> wishlist = [];
  List<Map<String, dynamic>> get wish => wishlist;

  WishlistProvider() {
    loadWishlist();
  }

  // Load wishlist from SharedPreferences
  Future<void> loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("wish");
    if (data != null) {
      wishlist = List<Map<String, dynamic>>.from(json.decode(data));
      notifyListeners();
    }
  }

  // Save wishlist to SharedPreferences
  Future<void> _saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("wish", json.encode(wishlist));
  }

  // Add product to wishlist
  bool addToWishlist(Map<String, dynamic> oneProduct) {
    for (var x in wishlist) {
      if (x["id"] == oneProduct["id"]) {
        x["quantity"] = (x["quantity"] ?? 1) + (oneProduct["quantity"] ?? 1);
        _saveWishlist();
        notifyListeners();
        return true;
      }
    }
    wishlist.add(oneProduct);
    _saveWishlist();
    notifyListeners();
    return false;
  }

  // Remove product by ID from wishlist
  void removeListById(int id) {
    wishlist.removeWhere((item) => item['id'] == id);
    _saveWishlist();
    notifyListeners();
  }

  // Clear wishlist
  void clearWishlist() {
    wishlist.clear();
    _saveWishlist();
    notifyListeners();
  }
}
