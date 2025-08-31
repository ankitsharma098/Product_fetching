import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/cart_model/cart_item.dart';
import '../repo/cart_repo.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository _cartRepository;

  CartBloc(this._cartRepository) : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<UpdateCartItem>(_onUpdateCartItem);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<ClearCart>(_onClearCart);
    on<ProcessCheckout>(_onProcessCheckout);
  }

  Future<void> _onLoadCart(LoadCart event, Emitter<CartState> emit) async {
    emit(CartLoading());
    try {
      final items = await _cartRepository.getCartItems();
      emit(CartLoaded(items));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onAddToCart(AddToCart event, Emitter<CartState> emit) async {
    try {
      final cartItem = CartItem(product: event.product, quantity: event.quantity);
      await _cartRepository.addToCart(cartItem);
      final items = await _cartRepository.getCartItems();
      emit(CartItemAdded(items));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onUpdateCartItem(UpdateCartItem event, Emitter<CartState> emit) async {
    try {
      final items = await _cartRepository.getCartItems();
      if (event.index < items.length) {
        final updatedItem = items[event.index].copyWith(quantity: event.newQuantity);
        await _cartRepository.updateCartItem(event.index, updatedItem);
        final updatedItems = await _cartRepository.getCartItems();
        emit(CartLoaded(updatedItems));
      }
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) async {
    try {
      await _cartRepository.removeFromCart(event.index);
      final items = await _cartRepository.getCartItems();
      emit(CartLoaded(items));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onClearCart(ClearCart event, Emitter<CartState> emit) async {
    try {
      await _cartRepository.clearCart();
      emit(const CartLoaded([]));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onProcessCheckout(ProcessCheckout event, Emitter<CartState> emit) async {
    try {
      await _cartRepository.clearCart();
      emit(CheckoutSuccess());
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }
}