// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'e_recipt_screen.dart';
// const Color primaryBlue = Color(0xFF1E88E5);
// const Color primaryYellow = Color(0xFFFFC107); 
// const Color primaryGreen = Color(0xFF388E3C); 
// const Color screenBackgroundColor = Color(0xFFF5F5F5);

// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;
//   final Widget? trailing; 

//   const CustomStatusBar({
//     required this.title,
//     this.onBack,
//     this.trailing,
//     Key? key,
//   }) : super(key: key);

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
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           GestureDetector(
//             onTap: onBack,
//             child: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.2),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons.arrow_back_ios_new,
//                 color: Colors.white,
//                 size: 18,
//               ),
//             ),
//           ),

//           Text(
//             title,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 20,
//               color: Colors.white,
//             ),
//           ),
//           trailing ?? const SizedBox(width: 40),
//         ],
//       ),
//     );
//   }
// }
// class ReviewSummaryScreen extends StatelessWidget {
//   const ReviewSummaryScreen({super.key});
//   final double subtotal = 25.00 + 25.00 + 22.00; 
//   final double deliveryCharge = 11.00;
//   final double totalAmount =
//       72.00 + 11.00; 

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
        
//           CustomStatusBar(
//             title: "Review Summary",
//             onBack: () => Navigator.pop(context),
//             trailing: Container(
//               width: 40,
//               height: 40,
//               color: Colors.transparent,
//             ),
//           ),
//           Container(height: 1, color: Colors.black.withOpacity(0.05)),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildProductItem(
//                     title: "Monstera Deliciosa Plant",
//                     subtitle: "Indoor",
//                     price: 25.00,
//                   ),
//                   _buildProductItem(
//                     title: "Watermelon Peperomia",
//                     subtitle: "Indoor",
//                     price: 25.00,
//                   ),
//                   _buildProductItem(
//                     title: "Calathea Medallion",
//                     subtitle: "Indoor",
//                     price: 22.00,
//                   ),

//                   const SizedBox(height: 20),
//                   const Divider(thickness: 1, color: Colors.black12),
//                   const SizedBox(height: 10),
//                   _buildOrderInfoRow("Order Date", "Dec 19, 2023 | 10:00 AM"),
//                   _buildOrderInfoRow("Promo code", "FR1254HGGWE"),
//                   _buildOrderInfoRow("Delivery Type", "Economy"),
//                   const SizedBox(height: 15),
//                   _buildOrderInfoRow(
//                     "Amount",
//                     "\$${subtotal.toStringAsFixed(2)}",
//                     isBold: true,
//                   ),
//                   _buildOrderInfoRow(
//                     "Delivery Charge",
//                     "\$${deliveryCharge.toStringAsFixed(2)}",
//                   ),
//                   _buildOrderInfoRow("Tax", "\$0.00"),
//                   const Divider(thickness: 2, color: Colors.black26),
//                   _buildOrderInfoRow(
//                     "Total Due",
//                     "\$${totalAmount.toStringAsFixed(2)}",
//                     isBold: true,
//                   ),

//                   const SizedBox(height: 100), 
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 10,
//               spreadRadius: 1,
//               offset: Offset(0, -2),
//             ),
//           ],
//         ),
//         child: SafeArea(
//           child: SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: () {
//                 // *** NAVIGATION CHANGE HERE ***
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const EReceiptScreen(),
//                   ),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: primaryBlue,
//                 padding: const EdgeInsets.symmetric(vertical: 18),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(15),
//                 ),
//               ),
//               child: Text(
//                 "Confirm & Pay \$${totalAmount.toStringAsFixed(2)}", // Updated text
//                 style: const TextStyle(
//                   fontSize: 18,
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//   Widget _buildProductItem({
//     required String title,
//     required String subtitle,
//     required double price,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 15),
//       padding: const EdgeInsets.only(bottom: 15),
//       decoration: const BoxDecoration(
//         border: Border(bottom: BorderSide(color: Colors.black12, width: 1)),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 60,
//             height: 60,
//             decoration: BoxDecoration(
//               color: Colors.grey.shade200,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: const Icon(
//               Icons.shopping_bag_outlined,
//               color: Colors.black54,
//             ),
//           ),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//                 const SizedBox(height: 5),
//                 Text(
//                   subtitle,
//                   style: const TextStyle(fontSize: 13, color: Colors.black54),
//                 ),
//                 const SizedBox(height: 5),
//                 Text(
//                   "\$${price.toStringAsFixed(2)}",
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildOrderInfoRow(String label, String value, {bool isBold = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 5),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: const TextStyle(color: Colors.black54, fontSize: 14),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               color: Colors.black,
//               fontSize: 14,
//               fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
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
//       title: 'Review and Receipt Flow',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primaryColor: primaryBlue,
//       ),
//       home:
//           const ReviewSummaryScreen(), // Start the app on the Review Summary Screen
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'e_recipt_screen.dart';
import '/features/auth/presentation/theme/color.dart'; // import your centralized color file

class CustomStatusBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;

  const CustomStatusBar({
    required this.title,
    this.onBack,
    this.trailing,
    Key? key,
  }) : super(key: key);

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
      color: primaryColor,
      padding: EdgeInsets.only(
        top: osStatusHeight + 5,
        left: 20,
        right: 20,
        bottom: 15,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onBack,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: white,
                size: 18,
              ),
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: white,
            ),
          ),
          trailing ?? const SizedBox(width: 40),
        ],
      ),
    );
  }
}

class ReviewSummaryScreen extends StatelessWidget {
  const ReviewSummaryScreen({super.key});

  final double subtotal = 25.00 + 25.00 + 22.00;
  final double deliveryCharge = 11.00;
  final double totalAmount = 72.00 + 11.00;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: [
          CustomStatusBar(
            title: "Review Summary",
            onBack: () => Navigator.pop(context),
            trailing: Container(width: 40, height: 40, color: transparent),
          ),
          Container(height: 1, color: black.withOpacity(0.05)),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProductItem(
                    title: "Monstera Deliciosa Plant",
                    subtitle: "Indoor",
                    price: 25.00,
                  ),
                  _buildProductItem(
                    title: "Watermelon Peperomia",
                    subtitle: "Indoor",
                    price: 25.00,
                  ),
                  _buildProductItem(
                    title: "Calathea Medallion",
                    subtitle: "Indoor",
                    price: 22.00,
                  ),
                  const SizedBox(height: 20),
                  Divider(thickness: 1, color: black.withOpacity(0.12)),
                  const SizedBox(height: 10),
                  _buildOrderInfoRow("Order Date", "Dec 19, 2023 | 10:00 AM"),
                  _buildOrderInfoRow("Promo code", "FR1254HGGWE"),
                  _buildOrderInfoRow("Delivery Type", "Economy"),
                  const SizedBox(height: 15),
                  _buildOrderInfoRow(
                    "Amount",
                    "\$${subtotal.toStringAsFixed(2)}",
                    isBold: true,
                  ),
                  _buildOrderInfoRow(
                    "Delivery Charge",
                    "\$${deliveryCharge.toStringAsFixed(2)}",
                  ),
                  _buildOrderInfoRow("Tax", "\$0.00"),
                  Divider(thickness: 2, color: black.withOpacity(0.26)),
                  _buildOrderInfoRow(
                    "Total Due",
                    "\$${totalAmount.toStringAsFixed(2)}",
                    isBold: true,
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              color: black.withOpacity(0.12),
              blurRadius: 10,
              spreadRadius: 1,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const EReceiptScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text(
                "Confirm & Pay \$${totalAmount.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 18,
                  color: white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductItem({
    required String title,
    required String subtitle,
    required double price,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: black.withOpacity(0.12), width: 1),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: silver,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.shopping_bag_outlined, color: grey),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: black,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 13, color: grey),
                ),
                const SizedBox(height: 5),
                Text(
                  "\$${price.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderInfoRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: grey, fontSize: 14)),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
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
      title: 'Review and Receipt Flow',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        primaryColor: primaryColor,
      ),
      home: const ReviewSummaryScreen(),
    );
  }
}
