import 'package:e_commerce_app/features/home/presentation/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../redux/action.dart';
import '../../../redux/state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int cartCount = 0;

  @override
  void initState() {
    super.initState();
    saveLoginFlag();
  }

  Future<void> saveLoginFlag() async {
    final SharedPreferences prefs =
    await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text(
          'Accenture',
          style: GoogleFonts.roboto(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          /// Favorite Icon
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.favorite,
                  color: Colors.white, // 👈 white icon
                  size: 28,
                ),
                onPressed: () {
                  if (context.mounted) {
                    context.push('/fav'); // or '/home'
                  }
                },
              ),
              StoreConnector<AppState, int>(
                converter: (store) => store.state.favItem.length,
                builder: (context, cartItemCount) {
                  if (cartItemCount == 0) {
                    return const SizedBox.shrink(); // No badge if cart is empty
                  }
                  return Positioned(
                    right: 6,
                    top: 6,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: Colors.red,
                      child: Text(
                        cartItemCount != 0 ? cartItemCount.toString() : '',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),

          /// Cart Icon with Badge
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.shopping_cart,
                  color: Colors.white, // 👈 white icon
                  size: 28,
                ),
                onPressed: () {
                  if (context.mounted) {
                    context.push('/card'); // or '/home'
                  }
                },
              ),
              StoreConnector<AppState, int>(
                converter: (store) => store.state.cart.length,
                builder: (context, cartItemCount) {
                  if (cartItemCount == 0) {
                    return const SizedBox.shrink(); // No badge if cart is empty
                  }
                  return Positioned(
                    right: 6,
                    top: 6,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: Colors.red,
                      child: Text(
                        cartItemCount != 0 ? cartItemCount.toString() : '',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.65,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(
            product: product,
            onFavorite: () {
              setState(() {
                product.isFavorite = !product.isFavorite;
              });
              if (product.isFavorite) {
                StoreProvider.of<AppState>(
                  context,
                ).dispatch(AddToFavAction(product));
              } else {
                StoreProvider.of<AppState>(
                  context,
                ).dispatch(RemoveFromFavCartAction(product));
              }
            },
            onAddToCart: () {
              StoreProvider.of<AppState>(
                context,
              ).dispatch(AddToCartAction(product));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${product.name} added to cart')),
              );
            },
          );
        },
      ),
    );
  }
}
