import 'package:flutter/material.dart';

class OfferCards extends StatelessWidget {
  const OfferCards({super.key});

  final List<Map<String, String>> offers = const [
    
    {'text': 'Apple iPhone17,\nFrom ₹102,900','img': 'assets/images/i17.webp'},
    {'text': 'Vivo X200Pro 5G,\nFrom ₹94,999', 'img': 'assets/images/vivox200.webp'},
    {'text': 'Samsung S24 5G"\nFrom ₹40,999', 'img': 'assets/images/s24.webp'},
    {'text': 'Poco-C75 5G"\nFrom ₹7,999', 'img': 'assets/images/POCO.webp'},
    {'text': 'Moto G45 5G"\nFrom ₹10,999', 'img': 'assets/images/moto.webp'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Text("Best deals on smartphones ",
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
          SizedBox(
            
            height: 220,
            child: ListView.separated(
              
              scrollDirection: Axis.horizontal,
              itemCount: offers.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final offer = offers[index];
                
                return _buildDealCard(offer['text']!, offer['img']!);
              },
            ),
          ),
        ],
      ),
    );
  }
  

  Widget _buildDealCard(String text, String imgPath) => SizedBox(
    width: 140,
    
    child: Card(
      
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18),
      
      ),
      child: Padding(
        
        padding: const EdgeInsets.all(10),
        
        
        child: Column(
          
          mainAxisAlignment: MainAxisAlignment.center,
           
          children: [
            
            
            SizedBox(
              height: 120,
              width: 120,
              child: Image.asset(imgPath, fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    ),
  );
}
