import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
  };
}

class MyApp extends StatelessWidget {
   const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recently Viewed Demo',
      scrollBehavior: MyCustomScrollBehavior(), //
      theme: ThemeData(primarySwatch: Colors.blue),
      home:  HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(body: SafeArea(child: RecentlyViewed()));
  }
}

class RecentlyViewed extends StatelessWidget {
   RecentlyViewed({super.key});

  final List<String> recentlyViewedImages =  [
    'assets/images/sony.webp',
    'assets/images/graphics card.webp',
    'assets/images/PIXEL10.webp',
    'assets/images/mac.webp',
    'assets/images/air.webp',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Recently Viewed Stores',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
         SizedBox(height: 10),
        SizedBox(
          height: 150,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding:  EdgeInsets.symmetric(horizontal: 16),
            itemCount: recentlyViewedImages.length,
            itemBuilder:
                (context, index) => Card(
                  child: SizedBox(
                    width: 100,
                    child: Image.asset(
                      recentlyViewedImages[index],
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
            separatorBuilder: (context, index) =>  SizedBox(width: 8),
          ),
        ),
      ],
    );
  }
}
