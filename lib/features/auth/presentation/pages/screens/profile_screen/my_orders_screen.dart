
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// const Color primaryBlue = Color(0xFF1565C0);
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
//           // Title Row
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
//               Flexible(
//                 child: Text(
//                   title,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 20,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
// class OrderItem {
//   final String name;
//   final String category;
//   final String quantity;
//   final String price;
//   final String imageUrl;
//   final String status;

//   OrderItem({
//     required this.name,
//     required this.category,
//     required this.quantity,
//     required this.price,
//     required this.imageUrl,
//     required this.status,
//   });
// }
// final List<OrderItem> activeOrders = [
//   OrderItem(
//     name: 'BMW M3 Competition Sedan',
//     category: 'Sport Sedan',
//     quantity: '01 unit',
//     price: '\$75,000',
//     imageUrl: 'assets/images/bmw_m3.jpg',
//     status: 'Track Order',
//   ),
//   OrderItem(
//     name: 'Toyota Corolla 2024 Hybrid',
//     category: 'Mid-size Sedan',
//     quantity: '01 unit',
//     price: '\$25,500',
//     imageUrl: 'assets/images/corolla.jpg',
//     status: 'Track Order',
//   ),
//   OrderItem(
//     name: 'Ford F-150 Raptor Premium',
//     category: 'Performance Truck',
//     quantity: '01 unit',
//     price: '\$68,000',
//     imageUrl: 'assets/images/f150.jpg',
//     status: 'Track Order',
//   ),
// ];

// final List<OrderItem> completedOrders = [
//   OrderItem(
//     name: 'Porsche 911 Carrera S Coupe',
//     category: 'Sports Car',
//     quantity: '01 unit',
//     price: '\$115,000',
//     imageUrl: 'assets/images/porsche_911.jpg',
//     status: 'Leave Review',
//   ),
//   OrderItem(
//     name: 'Honda Civic Si Sport Hatch',
//     category: 'Performance Hatch',
//     quantity: '01 unit',
//     price: '\$31,000',
//     imageUrl: 'assets/images/civic_si.jpg',
//     status: 'Leave Review',
//   ),
// ];

// final List<OrderItem> cancelledOrders = [
//   OrderItem(
//     name: 'Range Rover SV Autobiography',
//     category: 'Full-size SUV',
//     quantity: '01 unit',
//     price: '\$180,000',
//     imageUrl: 'assets/images/range_rover.jpg',
//     status: 'Re-Order',
//   ),
//   OrderItem(
//     name: 'Chevrolet Corvette Z06 GT',
//     category: 'Supercar',
//     quantity: '01 unit',
//     price: '\$110,000',
//     imageUrl: 'assets/images/corvetteo.jpg',
//     status: 'Re-Order',
//   ),
// ];
// class MyOrdersScreen extends StatelessWidget {
//   const MyOrdersScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarIconBrightness: Brightness.light,
//         statusBarBrightness: Brightness.dark,
//         statusBarColor: Colors.transparent,
//       ),
//     );

//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: Column(
//           children: [
//             CustomStatusBar(
//               title: "My Car Orders",
//               onBack: () => Navigator.pop(context),
//             ),
//             Container(
//               color: primaryBlue,
//               child: const TabBar(
//                 indicatorColor: Colors.white,
//                 labelColor: Colors.white,
//                 unselectedLabelColor: Color(0xFFBBDEFB),
//                 labelStyle: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                 ),
//                 unselectedLabelStyle: TextStyle(
//                   fontWeight: FontWeight.normal,
//                   fontSize: 16,
//                 ),
//                 tabs: [
//                   Tab(text: 'Active'),
//                   Tab(text: 'Completed'),
//                   Tab(text: 'Cancelled'),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: TabBarView(
//                 children: [
//                   _OrderList(orders: activeOrders),
//                   _OrderList(orders: completedOrders),
//                   _OrderList(orders: cancelledOrders),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// class _OrderList extends StatelessWidget {
//   final List<OrderItem> orders;
//   const _OrderList({required this.orders});

//   Color _getButtonColor(String status) {
//     if (status == 'Track Order' || status == 'Re-Order') return primaryBlue;
//     if (status == 'Leave Review') return Colors.grey.shade600;
//     return Colors.grey;
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (orders.isEmpty) {
//       return const Center(child: Text('No orders found in this category.'));
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.all(16),
//       itemCount: orders.length,
//       itemBuilder: (context, index) {
//         final order = orders[index];
//         return _buildOrderItemCard(order);
//       },
//     );
//   }

//   Widget _buildOrderItemCard(OrderItem order) {
//     final buttonColor = _getButtonColor(order.status);

//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       elevation: 0,
//       color: Colors.white,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 10),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Image
//             Container(
//               width: 80,
//               height: 80,
//               margin: const EdgeInsets.only(right: 12),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade200,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   order.imageUrl,
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) => const Center(
//                     child: Icon(Icons.car_rental, color: Colors.grey, size: 40),
//                   ),
//                 ),
//               ),
//             ),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     order.name,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Row(
//                     children: [
//                       Flexible(
//                         child: Text(
//                           order.category,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             color: Colors.grey.shade600,
//                             fontSize: 13,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 4),
//                       Flexible(
//                         child: Text(
//                           ' | Qty: ${order.quantity}',
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             color: Colors.grey.shade600,
//                             fontSize: 13,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         order.price,
//                         style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                           color: primaryBlue,
//                         ),
//                       ),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 6,
//                         ),
//                         decoration: BoxDecoration(
//                           color: buttonColor,
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: Text(
//                           order.status,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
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
//       title: 'Car Orders App',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primarySwatch: Colors.blue,
//       ),
//       home: const MyOrdersScreen(),
//     );
//   }
// }
import '/features/auth/presentation/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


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
      color: burgundy, // ✅ replaced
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
                      color: white, // ✅ replaced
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
                  color: black, // ✅ replaced
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.signal_cellular_4_bar,
                        color: white,
                        size: 18,
                      ), // ✅ replaced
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
                icon: const Icon(
                  Icons.arrow_back,
                  color: white, // ✅ replaced
                  size: 26,
                ),
                onPressed: onBack,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: white, // ✅ replaced
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class OrderItem {
  final String name;
  final String category;
  final String quantity;
  final String price;
  final String imageUrl;
  final String status;

  OrderItem({
    required this.name,
    required this.category,
    required this.quantity,
    required this.price,
    required this.imageUrl,
    required this.status,
  });
}

// Sample orders
final List<OrderItem> activeOrders = [
  OrderItem(
    name: 'BMW M3 Competition Sedan',
    category: 'Sport Sedan',
    quantity: '01 unit',
    price: '\$75,000',
    imageUrl: 'assets/images/bmw_m3.jpg',
    status: 'Track Order',
  ),
  OrderItem(
    name: 'Toyota Corolla 2024 Hybrid',
    category: 'Mid-size Sedan',
    quantity: '01 unit',
    price: '\$25,500',
    imageUrl: 'assets/images/corolla.jpg',
    status: 'Track Order',
  ),
];

final List<OrderItem> completedOrders = [
  OrderItem(
    name: 'Porsche 911 Carrera S Coupe',
    category: 'Sports Car',
    quantity: '01 unit',
    price: '\$115,000',
    imageUrl: 'assets/images/porsche_911.jpg',
    status: 'Leave Review',
  ),
];

final List<OrderItem> cancelledOrders = [
  OrderItem(
    name: 'Range Rover SV Autobiography',
    category: 'Full-size SUV',
    quantity: '01 unit',
    price: '\$180,000',
    imageUrl: 'assets/images/range_rover.jpg',
    status: 'Re-Order',
  ),
];

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        statusBarColor: Colors.transparent,
      ),
    );

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: cream, // ✅ replaced
        body: Column(
          children: [
            CustomStatusBar(
              title: "My Car Orders",
              onBack: () => Navigator.pop(context),
            ),
            Container(
              color: burgundy, // ✅ replaced
              child: const TabBar(
                indicatorColor: white, // ✅ replaced
                labelColor: white, // ✅ replaced
                unselectedLabelColor: Color(0xFFBBDEFB), // optional
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                unselectedLabelStyle: TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 16,
                ),
                tabs: [
                  Tab(text: 'Active'),
                  Tab(text: 'Completed'),
                  Tab(text: 'Cancelled'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _OrderList(orders: activeOrders),
                  _OrderList(orders: completedOrders),
                  _OrderList(orders: cancelledOrders),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  final List<OrderItem> orders;
  const _OrderList({required this.orders});

  Color _getButtonColor(String status) {
    if (status == 'Track Order' || status == 'Re-Order') return burgundy;
    if (status == 'Leave Review') return grey;
    return grey.withOpacity(0.5);
  }

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return const Center(
        child: Text(
          'No orders found in this category.',
          style: TextStyle(color: black),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return _buildOrderItemCard(order);
      },
    );
  }

  Widget _buildOrderItemCard(OrderItem order) {
    final buttonColor = _getButtonColor(order.status);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 0,
      color: white, // ✅ replaced
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Container(
              width: 80,
              height: 80,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: grey.withOpacity(0.2), // ✅ replaced
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  order.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(Icons.car_rental, color: grey, size: 40),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: black, // ✅ replaced
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          order.category,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: grey, // ✅ replaced
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          ' | Qty: ${order.quantity}',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: grey, // ✅ replaced
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        order.price,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: burgundy, // ✅ replaced
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: buttonColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          order.status,
                          style: const TextStyle(
                            color: white, // ✅ replaced
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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
