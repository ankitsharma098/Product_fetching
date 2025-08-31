import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import '../product_model/product_model.dart';

part 'cart_item.g.dart';

@HiveType(typeId: 0)
class CartItem extends Equatable {
  @HiveField(0)
  final Product product;

  @HiveField(1)
  final int quantity;

  const CartItem({required this.product, required this.quantity});

  CartItem copyWith({Product? product, int? quantity}) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  double get totalPrice => product.price * quantity;

  @override
  List<Object> get props => [product, quantity];
}
