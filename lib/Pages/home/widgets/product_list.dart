import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductList extends StatelessWidget {
  ProductList({super.key});

  final List<Product> sampleProducts = [
    Product(
      imageUrl: 'assets/images/cmf.webp',
      name: 'CMF by Nothing Buds 2a, 42 dB ANC, 34H Playtime, IPX4',
      price: '₹2,499',
      offerPrice: '₹1,799',
      offerPercent: 28,
    ),
    Product(
      imageUrl: 'assets/images/lapstand.webp',
      name: 'Fluent Aluminum 6 Adjustable Foldable Portable Laptop Stand (silver)',
      price: '₹1,449',
      offerPrice: '₹264',
      offerPercent: 18,
    ),
    Product(
      imageUrl: 'assets/images/glass.webp',
      name: 'Gradient Retro Square Sunglasses (56) (For Men, Silver)',
      price: '₹13,175',
      offerPrice: '₹2,399',
      offerPercent: 81,
    ),
    Product(
      imageUrl: 'assets/images/cleaing kit.webp',
      name: 'VRPRIME Laptop Cleaning Kit Screen Cleaner 500 ml ',
      price: '₹999',
      offerPrice: '₹377',
      offerPercent: 62,
    ),
    Product(
      imageUrl: 'assets/images/waterbottel.webp',
      name: 'HOUSE OF QUIRK Stainless Steel Vacuum Double Insulated Tumbler (1200 ML)',
      price: '₹1,999',
      offerPrice: '₹1,124',
      offerPercent: 43,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Featured Products',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 10),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: sampleProducts.length,
          itemBuilder: (_, i) {
            final p = sampleProducts[i];
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(8),
                      ),
                      child: Image.asset(
                        p.imageUrl,
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 7),
                          Row(
                            children: [
                              Text(
                                p.offerPrice,
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              SizedBox(width: 7),
                              Text(
                                p.price,
                                style: TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(width: 7),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red[50],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  "-${p.offerPercent}%",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Free Delivery",
                            style: TextStyle(
                              color: Colors.blue[800],
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(height: 8),
                          SizedBox(
                            width: 130,
                            child: ElevatedButton.icon(
                              icon: Icon(Icons.add_shopping_cart, size: 16),
                              label: Text(
                                "Add to Cart",
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF2874F0),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                padding: EdgeInsets.symmetric(vertical: 8),
                              ),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (_, __) => const SizedBox(height: 8),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
