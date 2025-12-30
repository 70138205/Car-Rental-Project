// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// // --- Global Theme Colors ---
// final Color primaryBlue = Colors.blue.shade700;
// final Color screenBackgroundColor = Colors.grey[100]!;

// // Define the custom shape for the detail cards
// class CartCardShape extends RoundedRectangleBorder {
//   const CartCardShape()
//     : super(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(15),
//           topRight: Radius.circular(15),
//           bottomLeft: Radius.circular(5),
//           bottomRight: Radius.circular(15),
//         ),
//       );
// }

// // --- Custom Status Bar & Header Widget (Blue Themed) ---
// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;

//   const CustomStatusBar({required this.title, this.onBack, Key? key})
//     : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     // Top padding for the actual OS status bar/notch area
//     final double osStatusHeight = MediaQuery.of(context).padding.top;

//     // Set system icons to LIGHT for the header's BLUE background
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarIconBrightness: Brightness.light,
//         statusBarBrightness: Brightness.dark,
//         statusBarColor: Colors.transparent,
//       ),
//     );

//     return Container(
//       color: primaryBlue, // Header background color is BLUE
//       padding: EdgeInsets.only(
//         top: osStatusHeight + 5,
//         left: 20,
//         right: 20,
//         bottom: 15,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // 1. iPhone Status Bar Mimicry (Time, Notch, Icons)
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Left: Time (9:41) - Color is WHITE
//               const Text(
//                 '9:41',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 15,
//                   height: 1.0,
//                 ),
//               ),
//               // Center: Notch Mimicry (Black remains black)
//               Container(
//                 width: 100,
//                 height: 25,
//                 decoration: BoxDecoration(
//                   color: Colors.black,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//               ),
//               // Right: Icons (Signal, WiFi, Battery) - Color is WHITE
//               const Row(
//                 children: [
//                   Icon(
//                     Icons.signal_cellular_4_bar,
//                     color: Colors.white,
//                     size: 18,
//                   ),
//                   SizedBox(width: 4),
//                   Icon(Icons.wifi, color: Colors.white, size: 18),
//                   SizedBox(width: 4),
//                   Icon(Icons.battery_full, color: Colors.white, size: 18),
//                 ],
//               ),
//             ],
//           ),

//           const SizedBox(height: 10),

//           // 2. Checkout Header Content (Icons and Text are WHITE)
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // Back Button
//               GestureDetector(
//                 onTap:
//                     onBack ??
//                     () => Navigator.of(context).pop(), // Default pop on back
//                 child: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.arrow_back_ios_new,
//                     color: Colors.white,
//                     size: 18,
//                   ),
//                 ),
//               ),
//               // Title - Color is WHITE
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                   color: Colors.white,
//                 ),
//               ),
//               // More options button - Color is WHITE
//               const Icon(Icons.more_vert, color: Colors.white),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // Helper for Section Titles (Text color is BLACK for contrast with screen background)
// Widget buildSectionHeader(String title) {
//   return Padding(
//     padding: const EdgeInsets.only(left: 20.0, bottom: 5.0, top: 15.0),
//     child: Text(
//       title,
//       style: const TextStyle(
//         fontSize: 18,
//         fontWeight: FontWeight.bold,
//         color: Colors.black87,
//       ),
//     ),
//   );
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/features/auth/presentation/theme/color.dart'; 

final Color headerBackgroundColor = burgundy;
final Color screenBackgroundColor = cream;

class CartCardShape extends RoundedRectangleBorder {
  const CartCardShape()
    : super(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
          bottomLeft: Radius.circular(5),
          bottomRight: Radius.circular(15),
        ),
      );
}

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
      color: headerBackgroundColor, 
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
              const Text(
                '9:41',
                style: TextStyle(
                  color: cream, 
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  height: 1.0,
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
              const Row(
                children: [
                  Icon(Icons.signal_cellular_4_bar, color: cream, size: 18),
                  SizedBox(width: 4),
                  Icon(Icons.wifi, color: cream, size: 18),
                  SizedBox(width: 4),
                  Icon(Icons.battery_full, color: cream, size: 18),
                ],
              ),
            ],
          ),

          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: onBack ?? () => Navigator.of(context).pop(),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: cream.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: cream,
                    size: 18,
                  ),
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: cream,
                ),
              ),

              const Icon(Icons.more_vert, color: cream),
            ],
          ),
        ],
      ),
    );
  }
}
Widget buildSectionHeader(String title) {
  return Padding(
    padding: const EdgeInsets.only(left: 20.0, bottom: 5.0, top: 15.0),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: black, 
      ),
    ),
  );
}
