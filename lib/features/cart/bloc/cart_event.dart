import 'package:equatable/equatable.dart';

import '../../../models/product_model/product_model.dart';
import '../../../models/user_detail_model/user_details_model.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class LoadCart extends CartEvent {}

class AddToCart extends CartEvent {
  final Product product;
  final int quantity;

  const AddToCart(this.product, {this.quantity = 1});

  @override
  List<Object> get props => [product, quantity];
}

class UpdateCartItem extends CartEvent {
  final int index;
  final int newQuantity;

  const UpdateCartItem(this.index, this.newQuantity);

  @override
  List<Object> get props => [index, newQuantity];
}

class RemoveFromCart extends CartEvent {
  final int index;

  const RemoveFromCart(this.index);

  @override
  List<Object> get props => [index];
}

class ClearCart extends CartEvent {}

class ProcessCheckout extends CartEvent {
  final UserDetails userDetails;

  const ProcessCheckout(this.userDetails);

  @override
  List<Object> get props => [userDetails];
}
