import 'package:e_commerce_app/features/home/presentation/widgets/product_card.dart';
import 'package:e_commerce_app/redux/action.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Mock Product for testing
  final mockProduct = Product(id: 1, name: 'Sample Product', price: 99.99, image: '');

  group('Cart and Favorite Actions', () {

    test('AddToCartAction should hold the correct product', () {
      final action = AddToCartAction(mockProduct);
      expect(action.product, equals(mockProduct));
      expect(action.product.id, '1');
    });

    test('RemoveFromCartAction should hold the correct product', () {
      final action = RemoveFromCartAction(mockProduct);
      expect(action.product, equals(mockProduct));
    });

    test('AddToFavAction should hold the correct product', () {
      final action = AddToFavAction(mockProduct);
      expect(action.product, equals(mockProduct));
    });

    test('RemoveFromFavCartAction should hold the correct product', () {
      final action = RemoveFromFavCartAction(mockProduct);
      expect(action.product, equals(mockProduct));
    });

  });
}