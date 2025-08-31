import 'package:hive/hive.dart';

import '../../../models/cart_model/cart_item.dart';

class CartRepository {
  static const String cartBoxName = 'cart_box';

  Future<Box<CartItem>> get _box async =>
      await Hive.openBox<CartItem>(cartBoxName);

  Future<List<CartItem>> getCartItems() async {
    final box = await _box;
    return box.values.toList();
  }

  Future<void> addToCart(CartItem item) async {
    final box = await _box;
    final existingItemIndex = box.values.toList().indexWhere(
      (cartItem) => cartItem.product.id == item.product.id,
    );

    if (existingItemIndex != -1) {
      final existingItem = box.getAt(existingItemIndex)!;
      final updatedItem = existingItem.copyWith(
        quantity: existingItem.quantity + item.quantity,
      );
      await box.putAt(existingItemIndex, updatedItem);
    } else {
      await box.add(item);
    }
  }

  Future<void> updateCartItem(int index, CartItem item) async {
    final box = await _box;
    await box.putAt(index, item);
  }

  Future<void> removeFromCart(int index) async {
    final box = await _box;
    await box.deleteAt(index);
  }

  Future<void> clearCart() async {
    final box = await _box;
    await box.clear();
  }
}
