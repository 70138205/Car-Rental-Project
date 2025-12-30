// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// const Color primaryBlue = Color(0xFF1565C0);
// const Color primaryGreen = Color(0xFF388E3C);

// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;

//   const CustomStatusBar({required this.title, this.onBack, Key? key})
//     : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final double osStatusHeight = MediaQuery.of(context).padding.top;
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarIconBrightness: Brightness.light,
//         statusBarBrightness: Brightness.dark,
//         statusBarColor: Colors.transparent,
//       ),
//     );

//     return Container(
//       color: primaryBlue,
//       padding: EdgeInsets.only(
//         top: osStatusHeight + 5,
//         left: 20,
//         right: 20,
//         bottom: 15,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Expanded(
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     '9:41',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 15,
//                       height: 1.0,
//                     ),
//                   ),
//                 ),
//               ),
//               Container(
//                 width: 100,
//                 height: 25,
//                 decoration: BoxDecoration(
//                   color: Colors.black,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//               ),
//               const Expanded(
//                 child: Align(
//                   alignment: Alignment.centerRight,
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         Icons.signal_cellular_4_bar,
//                         color: Colors.white,
//                         size: 18,
//                       ),
//                       SizedBox(width: 4),
//                       Icon(Icons.wifi, color: Colors.white, size: 18),
//                       SizedBox(width: 4),
//                       Icon(Icons.battery_full, color: Colors.white, size: 18),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 15),
//           Row(
//             children: [
//               IconButton(
//                 icon: const Icon(
//                   Icons.arrow_back,
//                   color: Colors.white,
//                   size: 26,
//                 ),
//                 onPressed: onBack,
//               ),
//               const SizedBox(width: 8),
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class WishlistItem {
//   final String name;
//   final String category;
//   final String price;
//   final String imageUrl;
//   final double rating;
//   final bool isAvailable;

//   WishlistItem({
//     required this.name,
//     required this.category,
//     required this.price,
//     required this.imageUrl,
//     this.rating = 4.5,
//     this.isAvailable = true,
//   });
// }

// final List<WishlistItem> carWishlist = [
//   WishlistItem(
//     name: 'BMW M3 Competition Sedan',
//     category: 'Sport Sedan',
//     price: '\$75,000',
//     imageUrl: 'assets/images/bmw_m3.jpg',
//     rating: 4.8,
//   ),
//   WishlistItem(
//     name: 'Porsche 911 Carrera S Coupe',
//     category: 'Sports Car',
//     price: '\$115,000',
//     imageUrl: 'assets/images/porsche_911.jpg',
//     rating: 4.9,
//   ),
//   WishlistItem(
//     name: 'Toyota Corolla 2024 Hybrid',
//     category: 'Mid-size Sedan',
//     price: '\$25,500',
//     imageUrl: 'assets/images/corolla.jpg',
//     rating: 4.2,
//     isAvailable: false,
//   ),
//   WishlistItem(
//     name: 'Ford F-150 Raptor Premium',
//     category: 'Performance Truck',
//     price: '\$68,000',
//     imageUrl: 'assets/images/f150.jpg',
//     rating: 4.7,
//   ),
//   WishlistItem(
//     name: 'Mercedes-Benz C-Class Deluxe',
//     category: 'Luxury Sedan',
//     price: '\$52,000',
//     imageUrl: 'assets/images/mercedes.png',
//     rating: 4.6,
//   ),
// ];

// class MyWishlistScreen extends StatelessWidget {
//   const MyWishlistScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarIconBrightness: Brightness.light,
//         statusBarBrightness: Brightness.dark,
//         statusBarColor: Colors.transparent,
//       ),
//     );

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: "My Car Wishlist",
//             onBack: () => Navigator.pop(context),
//           ),
//           Expanded(child: _WishlistGrid(items: carWishlist)),
//         ],
//       ),
//     );
//   }
// }

// // -----------------------------------------------------------------------------
// // Helper Widget for displaying the Wishlist Grid
// // -----------------------------------------------------------------------------
// class _WishlistGrid extends StatefulWidget {
//   final List<WishlistItem> items;
//   const _WishlistGrid({required this.items});

//   @override
//   State<_WishlistGrid> createState() => _WishlistGridState();
// }

// class _WishlistGridState extends State<_WishlistGrid> {
//   late List<WishlistItem> _currentItems;

//   @override
//   void initState() {
//     super.initState();
//     _currentItems = List.from(widget.items);
//   }

//   void _removeItem(WishlistItem item) {
//     setState(() {
//       _currentItems.remove(item);
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('${item.name} removed from Wishlist.'),
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_currentItems.isEmpty) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.favorite_border, size: 50, color: Colors.grey),
//             SizedBox(height: 10),
//             Text(
//               'Your Wishlist is Empty',
//               style: TextStyle(fontSize: 18, color: Colors.grey),
//             ),
//           ],
//         ),
//       );
//     }

//     return GridView.builder(
//       padding: const EdgeInsets.all(16.0),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         crossAxisSpacing: 16.0,
//         mainAxisSpacing: 16.0,
//         childAspectRatio: 0.7,
//       ),
//       itemCount: _currentItems.length,
//       itemBuilder: (context, index) {
//         final item = _currentItems[index];
//         return _buildWishlistItemCard(item);
//       },
//     );
//   }

//   Widget _buildWishlistItemCard(WishlistItem item) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       child: Stack(
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Container(
//                   margin: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade100,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Center(
//                     child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(10),
//                           child: Image.asset(
//                             item.imageUrl,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) {
//                               return const Icon(
//                                 Icons.directions_car,
//                                 color: primaryBlue,
//                                 size: 50,
//                               );
//                             },
//                           ),
//                         ),
//                         if (!item.isAvailable)
//                           Container(
//                             decoration: BoxDecoration(
//                               color: Colors.black.withOpacity(0.5),
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             child: const Center(
//                               child: Text(
//                                 'UNAVAILABLE',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),

//               Padding(
//                 padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       item.name,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Text(
//                             item.category,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                               color: Colors.grey.shade600,
//                               fontSize: 12,
//                             ),
//                           ),
//                         ),
//                         Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Icon(
//                               Icons.star,
//                               color: Colors.amber,
//                               size: 14,
//                             ),
//                             const SizedBox(width: 4),
//                             Text(
//                               item.rating.toString(),
//                               style: TextStyle(
//                                 color: Colors.grey.shade700,
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       item.price,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 15,
//                         color: primaryGreen,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 8),
//             ],
//           ),
//           Positioned(
//             top: 5,
//             right: 5,
//             child: GestureDetector(
//               onTap: () => _removeItem(item),
//               child: Container(
//                 padding: const EdgeInsets.all(6),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.9),
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 4,
//                     ),
//                   ],
//                 ),
//                 child: const Icon(Icons.favorite, color: Colors.red, size: 20),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Car Wishlist App',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primarySwatch: Colors.blue,
//       ),
//       home: const MyWishlistScreen(),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/features/auth/presentation/theme/color.dart'; // Import your colors.dart

class CustomStatusBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;

  const CustomStatusBar({required this.title, this.onBack, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double osStatusHeight = MediaQuery.of(context).padding.top;
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        statusBarColor: Colors.transparent,
      ),
    );

    return Container(
      color: primaryColor, // burgundy
      padding: EdgeInsets.only(
        top: osStatusHeight + 5,
        left: 20,
        right: 20,
        bottom: 15,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '9:41',
                    style: TextStyle(
                      color: white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
              Container(
                width: 100,
                height: 25,
                decoration: BoxDecoration(
                  color: black,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.signal_cellular_4_bar, color: white, size: 18),
                      SizedBox(width: 4),
                      Icon(Icons.wifi, color: white, size: 18),
                      SizedBox(width: 4),
                      Icon(Icons.battery_full, color: white, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: white, size: 26),
                onPressed: onBack,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class WishlistItem {
  final String name;
  final String category;
  final String price;
  final String imageUrl;
  final double rating;
  final bool isAvailable;

  WishlistItem({
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    this.rating = 4.5,
    this.isAvailable = true,
  });
}

final List<WishlistItem> carWishlist = [
  WishlistItem(
    name: 'BMW M3 Competition Sedan',
    category: 'Sport Sedan',
    price: '\$75,000',
    imageUrl: 'assets/images/bmw_m3.jpg',
    rating: 4.8,
  ),
  WishlistItem(
    name: 'Porsche 911 Carrera S Coupe',
    category: 'Sports Car',
    price: '\$115,000',
    imageUrl: 'assets/images/porsche_911.jpg',
    rating: 4.9,
  ),
  WishlistItem(
    name: 'Toyota Corolla 2024 Hybrid',
    category: 'Mid-size Sedan',
    price: '\$25,500',
    imageUrl: 'assets/images/corolla.jpg',
    rating: 4.2,
    isAvailable: false,
  ),
  WishlistItem(
    name: 'Ford F-150 Raptor Premium',
    category: 'Performance Truck',
    price: '\$68,000',
    imageUrl: 'assets/images/f150.jpg',
    rating: 4.7,
  ),
  WishlistItem(
    name: 'Mercedes-Benz C-Class Deluxe',
    category: 'Luxury Sedan',
    price: '\$52,000',
    imageUrl: 'assets/images/mercedes.png',
    rating: 4.6,
  ),
];

class MyWishlistScreen extends StatelessWidget {
  const MyWishlistScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        statusBarColor: Colors.transparent,
      ),
    );

    return Scaffold(
      backgroundColor: secondaryColor, // cream
      body: Column(
        children: [
          const CustomStatusBar(title: "My Car Wishlist"),
          Expanded(child: _WishlistGrid(items: carWishlist)),
        ],
      ),
    );
  }
}

class _WishlistGrid extends StatefulWidget {
  final List<WishlistItem> items;
  const _WishlistGrid({required this.items});

  @override
  State<_WishlistGrid> createState() => _WishlistGridState();
}

class _WishlistGridState extends State<_WishlistGrid> {
  late List<WishlistItem> _currentItems;

  @override
  void initState() {
    super.initState();
    _currentItems = List.from(widget.items);
  }

  void _removeItem(WishlistItem item) {
    setState(() {
      _currentItems.remove(item);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} removed from Wishlist.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_currentItems.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 50, color: grey),
            SizedBox(height: 10),
            Text(
              'Your Wishlist is Empty',
              style: TextStyle(fontSize: 18, color: grey),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 0.7,
      ),
      itemCount: _currentItems.length,
      itemBuilder: (context, index) {
        final item = _currentItems[index];
        return _buildWishlistItemCard(item);
      },
    );
  }

  Widget _buildWishlistItemCard(WishlistItem item) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: creamLight, // cream variant
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            item.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.directions_car,
                                color: burgundy,
                                size: 50,
                              );
                            },
                          ),
                        ),
                        if (!item.isAvailable)
                          Container(
                            decoration: BoxDecoration(
                              color: black.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Center(
                              child: Text(
                                'UNAVAILABLE',
                                style: TextStyle(
                                  color: white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: black,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            item.category,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: disabledColor,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, color: accentGold, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              item.rating.toString(),
                              style: TextStyle(
                                color: textColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.price,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: burgundy,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
          Positioned(
            top: 5,
            right: 5,
            child: GestureDetector(
              onTap: () => _removeItem(item),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: white.withOpacity(0.9),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: black.withOpacity(0.1), blurRadius: 4),
                  ],
                ),
                child: const Icon(Icons.favorite, color: errorRed, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car Wishlist App',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        primaryColor: primaryColor, // burgundy
        scaffoldBackgroundColor: backgroundColor, // cream
      ),
      home: const MyWishlistScreen(),
    );
  }
}
