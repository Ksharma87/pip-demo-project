import '../features/home/presentation/widgets/product_card.dart';

class AddToCartAction {
  final Product product;
  AddToCartAction(this.product);
}

class RemoveFromCartAction {
  final Product product;
  RemoveFromCartAction(this.product);
}

class AddToFavAction {
  final Product product;
  AddToFavAction(this.product);
}

class RemoveFromFavCartAction {
  final Product product;
  RemoveFromFavCartAction(this.product);
}
