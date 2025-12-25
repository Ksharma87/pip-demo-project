import 'package:e_commerce_app/features/home/presentation/widgets/product_card.dart';
import 'package:e_commerce_app/redux/action.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:redux/redux.dart';
import 'package:e_commerce_app/redux/reducer.dart';
import 'package:e_commerce_app/redux/state.dart';


void main() {
  group('Redux Store Integration Tests', () {
    late Store<AppState> store;
    final mockProduct = Product(id: 1, name: 'Laptop', price: 999.0, image: '');

    setUp(() {
      // Initialize a fresh store before each test
      store = Store<AppState>(
        appReducer,
        initialState: AppState(cart: [], favItem: []),
      );
    });

    test('Initial state should be empty', () {
      expect(store.state.cart, isEmpty);
      expect(store.state.favItem, isEmpty);
    });

    test('Dispatching AddToCartAction updates the store state', () {
      // 1. Act
      store.dispatch(AddToCartAction(mockProduct));

      // 2. Assert
      expect(store.state.cart.length, 1);
      expect(store.state.cart.first, equals(mockProduct));
    });

    test('Dispatching RemoveFromCartAction updates the store state', () {
      // 1. Arrange: Start with a product in the cart
      store = Store<AppState>(
        appReducer,
        initialState: AppState(cart: [], favItem: []),
      );

      // 2. Act
      store.dispatch(RemoveFromCartAction(mockProduct));

      // 3. Assert
      expect(store.state.cart, isEmpty);
    });

    test('Dispatching AddToFavAction updates favorites list', () {
      store.dispatch(AddToFavAction(mockProduct));

      expect(store.state.favItem.contains(mockProduct), isTrue);
    });
  });
}