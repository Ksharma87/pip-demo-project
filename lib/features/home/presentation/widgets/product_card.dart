import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final String image;
  final double price;
  final double rating;
  bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.rating = 1.0,
    this.isFavorite = false,
  });
}

final List<Product> products = [
  Product(
    id: 1,
    name: 'Nike Running Shoes',
    image:
        'https://img.freepik.com/free-photo/close-up-runner-shoes-with-red-laces_23-2148381975.jpg',
    price: 2999,
    rating: 4.5,
  ),
  Product(
    id: 2,
    name: 'Apple Headphones',
    image:
        'https://img.freepik.com/free-psd/technological-airpods-isolated_23-2151196889.jpg',
    price: 1999,
    rating: 4.3,
  ),
  Product(
    id: 3,
    name: 'Smart Watch',
    image:
        'https://img.freepik.com/premium-photo/smart-watch-with-black-band-that-says-smart-side_1171594-38634.jpg',
    price: 4999,
    rating: 4.6,
  ),
  Product(
    id: 4,
    name: 'Bluetooth Speaker',
    image:
        'https://img.freepik.com/premium-vector/realistic-black-bluetooth-speaker-with-power-blue-lead_62391-99.jpg',
    price: 1599,
    rating: 4.2,
  ),
  Product(
    id: 5,
    name: 'Wireless Mouse',
    image:
        'https://img.freepik.com/free-photo/black-wireless-computer-mouse_1268-11723.jpg',
    price: 799,
    rating: 4.1,
  ),
  Product(
    id: 6,
    name: 'Gaming Keyboard',
    image:
        'https://img.freepik.com/free-photo/rgb-gaming-keyboard_23-2148322779.jpg',
    price: 2499,
    rating: 4.6,
  ),
  Product(
    id: 7,
    name: 'Laptop Backpack',
    image:
        'https://img.freepik.com/free-photo/black-backpack-isolated_125540-345.jpg',
    price: 1799,
    rating: 4.4,
  ),
  Product(
    id: 8,
    name: 'DSLR Camera',
    image: 'https://img.freepik.com/free-photo/digital-camera_1203-8346.jpg',
    price: 35999,
    rating: 4.7,
  ),
  Product(
    id: 9,
    name: 'Wireless Earbuds',
    image:
        'https://img.freepik.com/free-photo/white-wireless-earbuds-case_23-2148534050.jpg',
    price: 1499,
    rating: 4.2,
  ),
  Product(
    id: 10,
    name: 'Fitness Band',
    image:
        'https://img.freepik.com/free-photo/fitness-tracker-band_23-2148525364.jpg',
    price: 999,
    rating: 4.0,
  ),

  // ---- fashion & lifestyle ----
  Product(
    id: 11,
    name: 'Men Casual Shirt',
    image:
        'https://img.freepik.com/free-photo/men-s-casual-shirt_53876-97215.jpg',
    price: 1299,
    rating: 4.3,
  ),
  Product(
    id: 12,
    name: 'Women Handbag',
    image: 'https://img.freepik.com/free-photo/woman-handbag_1203-8311.jpg',
    price: 2499,
    rating: 4.5,
  ),
  Product(
    id: 13,
    name: 'Sunglasses',
    image:
        'https://img.freepik.com/free-photo/sunglasses-white-background_1203-7963.jpg',
    price: 899,
    rating: 4.1,
  ),
  Product(
    id: 14,
    name: 'Leather Wallet',
    image: 'https://img.freepik.com/free-photo/leather-wallet_1203-8075.jpg',
    price: 699,
    rating: 4.2,
  ),
  Product(
    id: 15,
    name: 'Sports Cap',
    image: 'https://img.freepik.com/free-photo/baseball-cap_1203-8125.jpg',
    price: 499,
    rating: 4.0,
  ),

  // ---- home & gadgets ----
  Product(
    id: 16,
    name: 'Electric Kettle',
    image: 'https://img.freepik.com/free-photo/electric-kettle_1203-8384.jpg',
    price: 1999,
    rating: 4.4,
  ),
  Product(
    id: 17,
    name: 'Coffee Maker',
    image: 'https://img.freepik.com/free-photo/coffee-maker_1203-8420.jpg',
    price: 3499,
    rating: 4.6,
  ),
  Product(
    id: 18,
    name: 'Air Fryer',
    image:
        'https://img.freepik.com/free-photo/air-fryer-kitchen_23-2149052301.jpg',
    price: 5999,
    rating: 4.7,
  ),
  Product(
    id: 19,
    name: 'Vacuum Cleaner',
    image:
        'https://img.freepik.com/free-photo/vacuum-cleaner-floor_23-2148722163.jpg',
    price: 7999,
    rating: 4.5,
  ),
  Product(
    id: 20,
    name: 'Table Lamp',
    image: 'https://img.freepik.com/free-photo/table-lamp_1203-8466.jpg',
    price: 1299,
    rating: 4.1,
  ),

  // ---- more electronics ----
  Product(
    id: 21,
    name: 'Android Smartphone',
    image:
        'https://img.freepik.com/free-photo/smartphone-white-background_23-2148295236.jpg',
    price: 15999,
    rating: 4.4,
  ),
  Product(
    id: 22,
    name: 'Tablet Device',
    image: 'https://img.freepik.com/free-photo/tablet-device_1203-8381.jpg',
    price: 22999,
    rating: 4.5,
  ),
  Product(
    id: 23,
    name: 'Power Bank',
    image: 'https://img.freepik.com/free-photo/power-bank_1203-8136.jpg',
    price: 1199,
    rating: 4.2,
  ),
  Product(
    id: 24,
    name: 'USB-C Charger',
    image: 'https://img.freepik.com/free-photo/usb-charger_1203-8154.jpg',
    price: 699,
    rating: 4.1,
  ),
  Product(
    id: 25,
    name: 'Smart TV',
    image:
        'https://img.freepik.com/free-photo/smart-tv-living-room_23-2149030926.jpg',
    price: 45999,
    rating: 4.6,
  ),

  // ---- remaining items ----
  Product(
    id: 26,
    name: 'Office Chair',
    image: 'https://img.freepik.com/free-photo/office-chair_1203-8425.jpg',
    price: 8999,
    rating: 4.5,
  ),
  Product(
    id: 27,
    name: 'Study Table',
    image:
        'https://img.freepik.com/free-photo/wooden-study-table_1203-8409.jpg',
    price: 7499,
    rating: 4.3,
  ),
  Product(
    id: 28,
    name: 'Water Bottle',
    image: 'https://img.freepik.com/free-photo/water-bottle_1203-8139.jpg',
    price: 399,
    rating: 4.0,
  ),
  Product(
    id: 29,
    name: 'Running Shorts',
    image: 'https://img.freepik.com/free-photo/sports-shorts_1203-8105.jpg',
    price: 899,
    rating: 4.1,
  ),
  Product(
    id: 30,
    name: 'Yoga Mat',
    image: 'https://img.freepik.com/free-photo/yoga-mat_1203-8128.jpg',
    price: 999,
    rating: 4.4,
  ),

  // ---- filler for grid scrolling ----
];

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onFavorite;
  final VoidCallback onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.onFavorite,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurpleAccent.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Image + Favorite
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.network(
                    product.image,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 3,
                  right: 3,
                  child: InkWell(
                    onTap: onFavorite,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white.withValues(alpha: 0.8),
                      child: Icon(
                        product.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// Product Details
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₹${product.price}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, size: 16, color: Colors.amber),
                        Text(product.rating.toString()),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                SizedBox(
                  width: double.infinity,
                  child: InkWell(
                    onTap: onAddToCart,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.shopping_cart,
                            color: Colors.white,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Add to Cart',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
