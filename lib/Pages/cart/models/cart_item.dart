class CartItem {
  final String name;
  final String size;
  final String imageUrl;
  final double rating;
  final int originalPrice;
  final int discountedPrice;
  final String deliveryBy;

  CartItem({
    required this.name,
    required this.size,
    required this.imageUrl,
    required this.rating,
    required this.originalPrice,
    required this.discountedPrice,
    required this.deliveryBy,
  });
}

final List<CartItem> cartItems = [
  CartItem(
    name: 'Journey Run Running Shoes For Men (White , 8)',
    size: '8',
    imageUrl: 'assets/images/nikeshoe.webp',
    rating: 4.1,
    originalPrice: 8494,
    discountedPrice: 8495,
    deliveryBy: 'fri jan 23',
  ),
  CartItem(
    name: 'Apple iMac M4 (16 GB Unified/256 GB SSD/macOS Sequoia)(silver)',
    size: 'Pack of 1',
    imageUrl: 'assets/images/macmonitor.webp',
    rating: 3.8,
    originalPrice:134990 ,
    discountedPrice: 125990,
    deliveryBy: 'tue jan 6  ',
  ),
  CartItem(
    name: 'adidas Men Drogo M Running Shoe',
    size: 'Pack of 1',
    imageUrl: 'assets/images/adidas.jpg',
    rating: 3.8,
    originalPrice: 2699,
    discountedPrice: 1449,
    deliveryBy: 'Fri Feb 24',
  ),
];
