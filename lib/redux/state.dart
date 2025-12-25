import '../features/add_to_card/presentation/ui/card_page.dart';
import '../features/add_to_fav/presentation/ui/fav_card_page.dart';

class AppState {
  final List<CartItem> cart;
  final List<CartFavItem> favItem;

  AppState({this.cart = const [], this.favItem = const []});

  AppState copyWith({List<CartItem>? cart, List<CartFavItem>? fav}) {
    return AppState(cart: cart ?? this.cart, favItem: fav ?? favItem);
  }
}
