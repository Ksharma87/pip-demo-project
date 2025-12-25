import 'package:e_commerce_app/features/add_to_fav/presentation/ui/fav_card_page.dart';
import 'package:e_commerce_app/redux/state.dart';
import '../features/add_to_card/presentation/ui/card_page.dart';
import 'action.dart';

AppState appReducer(AppState state, dynamic action) {
  if (action is AddToCartAction) {
    List<CartItem> updatedCart = List.from(state.cart);

    final index = updatedCart.indexWhere(
      (item) => item.id == action.product.id,
    );

    if (index >= 0) {
      updatedCart[index].qty++;
    } else {
      updatedCart.add(
        CartItem(
          id: action.product.id,
          name: action.product.name,
          price: action.product.price,
          qty: 1,
          image: action.product.image,
        ),
      );
    }
    return state.copyWith(cart: updatedCart);
  } else if (action is RemoveFromCartAction) {
    List<CartItem> updatedCart = List.from(state.cart)
      ..removeWhere((item) => item.id == action.product.id);
    return state.copyWith(cart: updatedCart);
  }

  if (action is AddToFavAction) {
    List<CartFavItem> updatedCart = List.from(state.favItem);

    final index = updatedCart.indexWhere(
      (item) => item.id == action.product.id,
    );

    if (index >= 0) {
      updatedCart[index].qty++;
    } else {
      updatedCart.add(
        CartFavItem(
          id: action.product.id,
          name: action.product.name,
          price: action.product.price,
          qty: 1,
          image: action.product.image,
        ),
      );
    }
    return state.copyWith(fav: updatedCart);
  } else if (action is RemoveFromFavCartAction) {
    List<CartFavItem> updatedCart = List.from(state.favItem)
      ..removeWhere((item) => item.id == action.product.id);
    return state.copyWith(fav: updatedCart);
  }

  return state;
}
