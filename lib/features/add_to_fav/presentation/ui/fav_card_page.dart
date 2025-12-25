import 'package:e_commerce_app/features/home/presentation/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../redux/action.dart';
import '../../../../redux/state.dart';


class FavCartPage extends StatefulWidget {
  const FavCartPage({super.key});

  @override
  State<FavCartPage> createState() => _FavCartPageState();
}

class _FavCartPageState extends State<FavCartPage> {


  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, List<CartFavItem>>(
      converter: (store) => store.state.favItem,
      builder: (context, cartItemsFromStore) {
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () {
                context.pop(); // Go back
              },
            ),
            backgroundColor: Colors.deepPurple,
            title: Text(
              'My Favorites',
              style: GoogleFonts.roboto(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          body: cartItemsFromStore.isEmpty
              ? const Center(child: Text('Your cart is empty'))
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: cartItemsFromStore.length,
                        itemBuilder: (context, i) {
                          final item = cartItemsFromStore[i];
                          return Column(
                            children: [
                              Dismissible(
                                key: ValueKey(item.id),
                                // MUST be unique
                                direction: DismissDirection.endToStart,
                                background: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.08,
                                        ),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  alignment: Alignment.centerRight,
                                  child: const Icon(
                                    Icons.delete,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                                onDismissed: (direction) {
                                  StoreProvider.of<AppState>(
                                    context,
                                  ).dispatch(
                                    RemoveFromFavCartAction(
                                      Product(
                                        id: item.id,
                                        name: item.name,
                                        image: item.image,
                                        price: item.price,
                                        isFavorite: false
                                      ),
                                    ),
                                  );
                                },
                                child: _CartTile(
                                  item: item,
                                  onAdd: () => {},
                                  onMinus: () {},
                                  onRemove: () => {},
                                  // }), //cartItems.removeAt(i)),
                                ),
                              ),
                              SizedBox(height: 12),
                            ],
                          );
                        },
                      ),
                    )
                  ],
                ),
        );
      },
    );
  }
}

class CartFavItem {
  final int id;
  final String name;
  final String image;
  final double price;
  int qty;

  CartFavItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.qty = 1,
  });
}

class _CartTile extends StatelessWidget {
  final CartFavItem item;
  final VoidCallback onAdd;
  final VoidCallback onMinus;
  final VoidCallback onRemove;

  const _CartTile({
    required this.item,
    required this.onAdd,
    required this.onMinus,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 0),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.deepPurpleAccent.shade100.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                item.image,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),

            /// Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '₹${item.price}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 28,
        height: 28,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16),
      ),
    );
  }
}
