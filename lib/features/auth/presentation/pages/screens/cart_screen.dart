// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'payment_screen.dart';
// class _CartCardShape extends RoundedRectangleBorder {
//   const _CartCardShape()
//     : super(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(15),
//           topRight: Radius.circular(15),
//           bottomLeft: Radius.circular(5),
//           bottomRight: Radius.circular(15),
//         ),
//       );
// }
// class _CustomStatusBar extends StatelessWidget {
//   const _CustomStatusBar();

//   @override
//   Widget build(BuildContext context) {
//     // Top padding for the actual OS status bar/notch area
//     final double osStatusHeight = MediaQuery.of(context).padding.top;

//     // Set system icons to LIGHT for the header's BLUE background
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarIconBrightness:
//             Brightness.light, // Icons (Time, Signal) will be white
//         statusBarBrightness:
//             Brightness.dark, // iOS status bar content will be light
//         statusBarColor: Colors.transparent,
//       ),
//     );

//     return Container(
//       color: Colors.blue.shade700, // Header background color is now BLUE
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
//             // Changed layout to use Expanded widgets for centering the Notch
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Left: Time (9:41) - Use Expanded and Align to push to the left edge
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
//               // Center: Notch Mimicry (Black remains black) - Now centered
//               Container(
//                 width: 100,
//                 height: 25,
//                 decoration: BoxDecoration(
//                   color: Colors.black,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//               ),
//               // Right: Icons (Signal, WiFi, Battery) - Use Expanded and Align to push to the right edge
//               const Expanded(
//                 child: Align(
//                   alignment: Alignment.centerRight,
//                   child: Row(
//                     mainAxisSize:
//                         MainAxisSize.min, // Keeps icons tightly packed
//                     children: [
//                       // Removed SizedBox before the first icon to move the group slightly right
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

//           const SizedBox(height: 10),

//           // 2. Checkout Header Content (Icons and Text are WHITE)
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // Back Button (White Icon, Transparent background)
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.2),
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(
//                   Icons.arrow_back_ios_new,
//                   color: Colors.white,
//                   size: 18,
//                 ),
//               ),
//               // Title - Color is WHITE
//               const Text(
//                 'Checkout',
//                 style: TextStyle(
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

// class CartScreen extends StatelessWidget {
//   const CartScreen({Key? key}) : super(key: key);

//   // Helper function to build the detail cards (UPDATED TO BLUE)
//   Widget _buildDetailCard({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required Color iconColor,
//     required bool showEdit,
//   }) {
//     return Card(
//       color: Colors.blue.shade700, // Card background is now BLUE
//       margin: const EdgeInsets.symmetric(vertical: 7, horizontal: 20),
//       elevation: 3,
//       shape: const _CartCardShape(),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 15.0),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Icon(icon, color: Colors.white, size: 22), // Icon is WHITE
//             const SizedBox(width: 15),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ), // Title is WHITE
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     subtitle,
//                     style: TextStyle(
//                       fontSize: 13,
//                       color: Colors.white.withOpacity(0.8),
//                     ), // Subtitle is Light White
//                   ),
//                 ],
//               ),
//             ),
//             if (showEdit)
//               Container(
//                 padding: const EdgeInsets.all(5),
//                 // Edit Icon background is lighter blue/white
//                 decoration: BoxDecoration(
//                   color: Colors.blue.shade500,
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(
//                   Icons.edit,
//                   color: Colors.white,
//                   size: 16,
//                 ), // Edit Icon is WHITE
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Helper for Section Titles (Text color is BLACK for contrast with screen background)
//   Widget _buildSectionHeader(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 20.0, bottom: 5.0, top: 15.0),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//           color: Colors.black87,
//         ),
//       ),
//     );
//   }

//   // Helper for Car Summary Card (UPDATED TO BLUE)
//   Widget _buildCarSummaryCard(Color primaryColor) {
//     return Card(
//       color: Colors.blue.shade700, // Card background is now BLUE
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       elevation: 3,
//       shape: const _CartCardShape(),
//       child: Padding(
//         padding: const EdgeInsets.all(15.0),
//         child: Row(
//           children: [
//             // Placeholder for Jeep Recon image asset (Image remains unchanged)
//             Container(
//               width: 60,
//               height: 40,
//               color: Colors.white12,
//               child: const Center(
//                 child: Text(
//                   "Car",
//                   style: TextStyle(color: Colors.white, fontSize: 10),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 15),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Jeep Recon',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ), // Text is WHITE
//                   ),
//                   Text(
//                     'For Sale',
//                     style: TextStyle(
//                       fontSize: 13,
//                       color: Colors.white.withOpacity(0.8),
//                     ), // Text is Light White
//                   ),
//                 ],
//               ),
//             ),
//             Text(
//               '\$100 / hour',
//               style: const TextStyle(
//                 fontSize: 15,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white, // Price is WHITE
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final Color primaryBlue = Colors.blue.shade700;

//     // Main Scaffold has the dark blue color from the app's frame/bezel
//     return Scaffold(
//       // *** CHANGE MADE HERE: Background color is set to light gray to remove the blue in the footer area ***
//       backgroundColor: Colors.grey[100],
//       body: Container(
//         // The main content container with rounded top corners and off-white background
//         decoration: BoxDecoration(
//           color: Colors.grey[100],
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(30),
//             topRight: Radius.circular(30),
//           ),
//         ),
//         child: Column(
//           children: [
//             // 1. Custom Status Bar & Header (Now Blue)
//             const _CustomStatusBar(),

//             // A light shadow for separation below the header
//             Container(height: 1, color: Colors.black.withOpacity(0.05)),

//             // 2. SCROLLABLE CONTENT
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.only(bottom: 20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // --- Selected Car ---
//                     _buildSectionHeader('Selected Car'),
//                     _buildCarSummaryCard(primaryBlue), // Card is Blue
//                     // --- Shipping Address ---
//                     _buildSectionHeader('Shipping Address'),
//                     _buildDetailCard(
//                       // Card is Blue
//                       title: 'Home Address',
//                       subtitle: 'New York, NY 10022, USA\n+1 (212) 555-0198',
//                       icon: Icons.location_on,
//                       iconColor: primaryBlue,
//                       showEdit: true,
//                     ),
//                     _buildDetailCard(
//                       // Card is Blue
//                       title: 'Pickup Address',
//                       subtitle: 'New York, NY 10022, USA\n+1 (212) 555-0198',
//                       icon: Icons.location_on,
//                       iconColor: primaryBlue,
//                       showEdit: true,
//                     ),

//                     // --- Add Shipping Address Button ---
//                     Padding(
//                       padding: const EdgeInsets.only(
//                         left: 20.0,
//                         top: 10,
//                         bottom: 20,
//                       ),
//                       child: TextButton.icon(
//                         onPressed: () {},
//                         icon: Icon(Icons.add_circle, color: primaryBlue),
//                         label: Text(
//                           'Add Shipping Address',
//                           style: TextStyle(
//                             color: primaryBlue,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),

//                     // --- When's Your Trip? (Total Price Display) ---
//                     _buildSectionHeader("When's Your Trip?"),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),

//       // --- FIXED FOOTER (Total Price & Button) ---
//       bottomNavigationBar: Container(
//         height: 120,
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: SafeArea(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Rental Price',
//                     style: TextStyle(fontSize: 16, color: Colors.black54),
//                   ),
//                   Text(
//                     '\$300 / hour',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: primaryBlue,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 15),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     // --- NAVIGATION CODE ADDED HERE ---
//                     Navigator.of(context).push(
//                       MaterialPageRoute(
//                         builder: (context) => const CheckoutDetailsScreen(),
//                       ),
//                     );
//                     // print is removed as we are now navigating
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: primaryBlue,
//                     padding: const EdgeInsets.symmetric(vertical: 18),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: const Text(
//                     'Continue to Checkout',
//                     style: TextStyle(
//                       fontSize: 18,
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// accurate code of rent or buy
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'payment_screen.dart'; // ✅ Import your payment screen

// // --- SHARED CONSTANTS ---
// const Color primaryBlue = Color(0xFF1E88E5);
// const Color screenBackgroundColor = Color(0xFFF5F5F5);
// const Color cardColor = Colors.white;
// const Color activeCardColor = primaryBlue;

// // --- 1. Custom Status Bar with Time + Notch + Icons ---
// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;
//   const CustomStatusBar({required this.title, this.onBack, Key? key})
//     : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final double osStatusHeight = MediaQuery.of(context).padding.top;

//     // Light icons for blue background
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
//           // 1. Simulated System Bar (time, notch, icons)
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

//           const SizedBox(height: 10),

//           // 2. Header Row (Back, Title, More)
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               GestureDetector(
//                 onTap: onBack,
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
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                   color: Colors.white,
//                 ),
//               ),
//               const Icon(Icons.more_vert, color: Colors.white),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- 2. MAIN CHECKOUT SCREEN ---
// class CartScreen extends StatefulWidget {
//   const CartScreen({Key? key}) : super(key: key);
//   @override
//   State<CartScreen> createState() => _CheckoutScreenState();
// }

// enum FeatureMode { rent, buy }

// class _CheckoutScreenState extends State<CartScreen> {
//   FeatureMode currentMode = FeatureMode.rent;

//   Widget _buildModeButton(String title, FeatureMode mode) {
//     final bool isActive = currentMode == mode;
//     return Expanded(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 5.0),
//         child: ElevatedButton(
//           onPressed: () {
//             setState(() {
//               currentMode = mode;
//             });
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: isActive ? primaryBlue : screenBackgroundColor,
//             foregroundColor: isActive ? Colors.white : Colors.black87,
//             elevation: 0,
//             padding: const EdgeInsets.symmetric(vertical: 12),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//           child: Text(
//             title,
//             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildAddressCard(String title, String details, IconData icon) {
//     return Card(
//       color: activeCardColor,
//       margin: const EdgeInsets.only(bottom: 15),
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       child: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Icon(icon, color: Colors.white, size: 24),
//             const SizedBox(width: 15),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     details,
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.white.withOpacity(0.8),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const Icon(Icons.edit, color: Colors.white, size: 18),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildActionSection() {
//     if (currentMode == FeatureMode.rent) {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "When's Your Trip?",
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Colors.black,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Card(
//             color: cardColor,
//             elevation: 1,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(15.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     '03-07-2025 - 05-07-2025',
//                     style: TextStyle(fontSize: 15),
//                   ),
//                   Icon(Icons.calendar_today, color: primaryBlue, size: 18),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           Card(
//             color: cardColor,
//             elevation: 1,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(15.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Miami, 786 FL (Change Pickup/Return)',
//                     style: TextStyle(fontSize: 15),
//                   ),
//                   Icon(Icons.map, color: primaryBlue, size: 18),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       );
//     } else {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Delivery Options",
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Colors.black,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Card(
//             color: cardColor,
//             elevation: 1,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(15.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Standard Delivery (Est. 5-7 days)',
//                     style: TextStyle(fontSize: 15),
//                   ),
//                   TextButton(
//                     onPressed: () {},
//                     child: Text(
//                       'Change',
//                       style: TextStyle(
//                         color: primaryBlue,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       );
//     }
//   }

//   Widget _buildFooter(BuildContext context) {
//     String priceText = currentMode == FeatureMode.rent
//         ? "\$300 / 3 days"
//         : "\$9,000";
//     String buttonText = currentMode == FeatureMode.rent
//         ? 'Continue to Checkout (Rent)'
//         : 'Proceed to Checkout (Buy)';

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 10,
//             offset: Offset(0, -2),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   currentMode == FeatureMode.rent
//                       ? 'Rental Price'
//                       : 'Total Price',
//                   style: const TextStyle(fontSize: 16, color: Colors.black87),
//                 ),
//                 Text(
//                   priceText,
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: primaryBlue,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 15),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const CheckoutDetailsScreen(),
//                     ),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: primaryBlue,
//                   padding: const EdgeInsets.symmetric(vertical: 18),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                 ),
//                 child: Text(
//                   buttonText,
//                   style: const TextStyle(
//                     fontSize: 18,
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: 'Checkout',
//             onBack: () => Navigator.maybePop(context),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       _buildModeButton('Rent', FeatureMode.rent),
//                       _buildModeButton('Buy', FeatureMode.buy),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                   const Text(
//                     'Selected Car',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Card(
//                     color: activeCardColor,
//                     margin: const EdgeInsets.only(bottom: 20),
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Row(
//                         children: [
//                           Container(
//                             width: 40,
//                             height: 40,
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.3),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: const Icon(
//                               Icons.directions_car,
//                               color: Colors.white,
//                               size: 20,
//                             ),
//                           ),
//                           const SizedBox(width: 15),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Jeep Recon',
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 Text(
//                                   currentMode == FeatureMode.rent
//                                       ? 'For Rent'
//                                       : 'For Sale',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.white.withOpacity(0.8),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Text(
//                             currentMode == FeatureMode.rent
//                                 ? '\$100 / hour'
//                                 : '\$9,000',
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const Text(
//                     'Shipping Address',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   if (currentMode == FeatureMode.rent) ...[
//                     _buildAddressCard(
//                       'Home Address',
//                       'New York, NY 10022, USA\n+1 (212) 555-0198',
//                       Icons.location_on,
//                     ),
//                     _buildAddressCard(
//                       'Pickup Address',
//                       'New York, NY 10022, USA\n+1 (212) 555-0198',
//                       Icons.location_on,
//                     ),
//                   ] else ...[
//                     _buildAddressCard(
//                       'Delivery Address',
//                       'Street 10, DHA Phase 5, Lahore, PK\n+92 300 1234567',
//                       Icons.home,
//                     ),
//                   ],
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 20.0),
//                     child: Row(
//                       children: [
//                         const Icon(
//                           Icons.add_circle_outline,
//                           color: primaryBlue,
//                         ),
//                         const SizedBox(width: 8),
//                         Text(
//                           'Add Shipping Address',
//                           style: TextStyle(
//                             color: primaryBlue,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   _buildActionSection(),
//                 ],
//               ),
//             ),
//           ),
//           _buildFooter(context),
//         ],
//       ),
//     );
//   }
// }

// // --- MAIN APP ENTRY POINT ---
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
//       title: 'E-Commerce Flow',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primarySwatch: Colors.blue,
//       ),
//       home: const CartScreen(),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'payment_screen.dart';

// // --- Placeholder for Payment Screen (Required for Navigator) ---
// // Since the user's provided code navigated to this screen,
// // we include a placeholder to ensure the code compiles and runs.
// // class CheckoutDetailsScreen extends StatelessWidget {
// //   const CheckoutDetailsScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Payment Details'),
// //         backgroundColor: primaryBlue,
// //         foregroundColor: Colors.white,
// //       ),
// //       body: const Center(
// //         child: Text(
// //           'This is the next screen (Payment/Checkout Details)',
// //           style: TextStyle(fontSize: 18),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // --- SHARED CONSTANTS ---
// const Color primaryBlue = Color(0xFF1E88E5);
// const Color screenBackgroundColor = Color(0xFFF5F5F5);
// const Color cardColor = Colors.white;
// const Color activeCardColor = primaryBlue;

// // --- Mock Data Structures ---
// enum FeatureMode { rent, buy }

// enum PaymentMethod { card, paypal, applePay }

// class Address {
//   final String title;
//   final String details;
//   final IconData icon;

//   Address({required this.title, required this.details, required this.icon});
// }

// // Mock addresses (Adjusted mock addresses for both Rent and Buy scenarios)
// final List<Address> mockAddresses = [
//   Address(
//     title: 'Home Address',
//     details: 'New York, NY 10022, USA\n+1 (212) 555-0198',
//     icon: Icons.location_on,
//   ),
//   Address(
//     title: 'Work Address',
//     details: 'Street 10, DHA Phase 5, Lahore, PK\n+92 300 1234567',
//     icon: Icons.work,
//   ),
//   Address(
//     title: 'Pickup Location',
//     details: 'Miami Airport Rental Office, FL 33142',
//     icon: Icons.apartment,
//   ),
// ];

// // --- 1. Custom Status Bar with Time + Notch + Icons (Unchanged) ---
// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;
//   const CustomStatusBar({required this.title, this.onBack, Key? key})
//     : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final double osStatusHeight = MediaQuery.of(context).padding.top;

//     // Light icons for blue background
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
//           // 1. Simulated System Bar (time, notch, icons)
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

//           const SizedBox(height: 10),

//           // 2. Header Row (Back, Title, More)
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               GestureDetector(
//                 onTap: onBack,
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
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                   color: Colors.white,
//                 ),
//               ),
//               const Icon(Icons.more_vert, color: Colors.white),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- 2. MAIN CART/CHECKOUT SCREEN (Updated for Image 2 features) ---
// class CartScreen extends StatefulWidget {
//   const CartScreen({Key? key}) : super(key: key);
//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   // State variables for selection, mirroring Image 2's interactivity
//   FeatureMode currentMode = FeatureMode.rent;
//   int selectedAddressIndex = 0; // Index of the currently active address
//   PaymentMethod selectedPaymentMethod = PaymentMethod.card;

//   // --- Utility Widgets ---

//   Widget _buildModeButton(String title, FeatureMode mode) {
//     final bool isActive = currentMode == mode;
//     return Expanded(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 5.0),
//         child: ElevatedButton(
//           onPressed: () {
//             setState(() {
//               currentMode = mode;
//               // Resetting state for demonstration (optional, but clean)
//               selectedAddressIndex = 0;
//             });
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: isActive ? primaryBlue : cardColor,
//             foregroundColor: isActive ? Colors.white : Colors.black87,
//             elevation: 0,
//             padding: const EdgeInsets.symmetric(vertical: 12),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10),
//               side: isActive
//                   ? BorderSide.none
//                   : const BorderSide(color: Colors.black12),
//             ),
//           ),
//           child: Text(
//             title,
//             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//           ),
//         ),
//       ),
//     );
//   }

//   // UPDATED: Now handles selection logic and styling for active/inactive states
//   Widget _buildAddressCard(Address address, int index) {
//     final bool isActive = selectedAddressIndex == index;
//     final Color cardBg = isActive ? activeCardColor : cardColor;
//     final Color textColor = isActive ? Colors.white : Colors.black87;
//     final Color subTextColor = isActive ? Colors.white70 : Colors.black54;

//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           selectedAddressIndex = index;
//         });
//       },
//       child: Card(
//         color: cardBg,
//         margin: const EdgeInsets.only(bottom: 15),
//         elevation: isActive ? 4 : 0.5,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(15),
//           side: isActive
//               ? BorderSide.none
//               : const BorderSide(color: Colors.black12, width: 1.0),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Icon(address.icon, color: textColor, size: 24),
//               const SizedBox(width: 15),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       address.title,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: textColor,
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     Text(
//                       address.details,
//                       style: TextStyle(fontSize: 14, color: subTextColor),
//                     ),
//                   ],
//                 ),
//               ),
//               // Selection Indicator (as per Image 2)
//               Icon(
//                 isActive ? Icons.check_circle : Icons.radio_button_off,
//                 color: isActive ? Colors.white : primaryBlue,
//                 size: 20,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // NEW: Widget for selecting payment methods (as per Image 2)
//   Widget _buildPaymentMethodCard(
//     String title,
//     String subtitle,
//     IconData icon,
//     PaymentMethod mode,
//     Color iconColor,
//   ) {
//     final bool isActive = selectedPaymentMethod == mode;
//     final Color cardBg = isActive ? activeCardColor : cardColor;
//     final Color textColor = isActive ? Colors.white : Colors.black87;
//     final Color subTextColor = isActive ? Colors.white70 : Colors.black54;

//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           selectedPaymentMethod = mode;
//         });
//       },
//       child: Card(
//         color: cardBg,
//         margin: const EdgeInsets.only(bottom: 15),
//         elevation: isActive ? 4 : 0.5,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(15),
//           side: isActive
//               ? BorderSide.none
//               : const BorderSide(color: Colors.black12, width: 1.0),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Row(
//             children: [
//               // Icon/Logo Area
//               Container(
//                 width: 40,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   color: isActive
//                       ? Colors.white.withOpacity(0.2)
//                       : Colors.blue.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Icon(icon, color: isActive ? Colors.white : iconColor),
//               ),
//               const SizedBox(width: 15),
//               // Text Content
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                         color: textColor,
//                       ),
//                     ),
//                     Text(
//                       subtitle,
//                       style: TextStyle(fontSize: 14, color: subTextColor),
//                     ),
//                   ],
//                 ),
//               ),
//               // Selection Indicator
//               Icon(
//                 isActive ? Icons.check_circle : Icons.radio_button_off,
//                 color: isActive ? Colors.white : primaryBlue,
//                 size: 20,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Action section remains mostly the same, now correctly placed in the flow
//   Widget _buildActionSection() {
//     if (currentMode == FeatureMode.rent) {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "When's Your Trip?",
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Colors.black,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Card(
//             color: cardColor,
//             elevation: 1,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(15.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     '03-07-2025 - 05-07-2025',
//                     style: TextStyle(fontSize: 15),
//                   ),
//                   Icon(Icons.calendar_today, color: primaryBlue, size: 18),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           Card(
//             color: cardColor,
//             elevation: 1,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(15.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Miami, 786 FL (Change Pickup/Return)',
//                     style: TextStyle(fontSize: 15),
//                   ),
//                   Icon(Icons.map, color: primaryBlue, size: 18),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//         ],
//       );
//     } else {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Delivery Options",
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Colors.black,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Card(
//             color: cardColor,
//             elevation: 1,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(15.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Standard Delivery (Est. 5-7 days)',
//                     style: TextStyle(fontSize: 15),
//                   ),
//                   TextButton(
//                     onPressed: () {},
//                     child: Text(
//                       'Change',
//                       style: TextStyle(
//                         color: primaryBlue,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//         ],
//       );
//     }
//   }

//   Widget _buildFooter(BuildContext context) {
//     String priceText = currentMode == FeatureMode.rent
//         ? "\$300 / 3 days"
//         : "\$9,000";
//     String buttonText = currentMode == FeatureMode.rent
//         ? 'Continue to Checkout (Rent)'
//         : 'Proceed to Checkout (Buy)';

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 10,
//             offset: Offset(0, -2),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   currentMode == FeatureMode.rent
//                       ? 'Rental Price'
//                       : 'Total Price',
//                   style: const TextStyle(fontSize: 16, color: Colors.black87),
//                 ),
//                 Text(
//                   priceText,
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: primaryBlue,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 15),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const CheckoutDetailsScreen(),
//                     ),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: primaryBlue,
//                   padding: const EdgeInsets.symmetric(vertical: 18),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                 ),
//                 child: Text(
//                   buttonText,
//                   style: const TextStyle(
//                     fontSize: 18,
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Filter addresses based on mode
//     final List<Address> addressesToShow = currentMode == FeatureMode.rent
//         ? mockAddresses
//         : mockAddresses.sublist(0, 2); // Show first two addresses for Buy

//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: 'Checkout',
//             onBack: () => Navigator.maybePop(context),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Rent/Buy Toggle Buttons
//                   Row(
//                     children: [
//                       _buildModeButton('Rent', FeatureMode.rent),
//                       _buildModeButton('Buy', FeatureMode.buy),
//                     ],
//                   ),
//                   const SizedBox(height: 20),

//                   // Selected Car (Unchanged Card style)
//                   const Text(
//                     'Selected Car',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Card(
//                     color: activeCardColor,
//                     margin: const EdgeInsets.only(bottom: 20),
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Row(
//                         children: [
//                           Container(
//                             width: 40,
//                             height: 40,
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.3),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: const Icon(
//                               Icons.directions_car,
//                               color: Colors.white,
//                               size: 20,
//                             ),
//                           ),
//                           const SizedBox(width: 15),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Jeep Recon',
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 Text(
//                                   currentMode == FeatureMode.rent
//                                       ? 'For Rent'
//                                       : 'For Sale',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.white.withOpacity(0.8),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Text(
//                             currentMode == FeatureMode.rent
//                                 ? '\$100 / hour'
//                                 : '\$9,000',
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   // Shipping/Delivery Address Selection (Image 2 Feature)
//                   Text(
//                     currentMode == FeatureMode.rent
//                         ? 'Pickup/Return Address'
//                         : 'Delivery Address',
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 10),

//                   // Dynamically build address cards
//                   ...List.generate(addressesToShow.length, (index) {
//                     return _buildAddressCard(addressesToShow[index], index);
//                   }),

//                   // Add Address Button
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 20.0),
//                     child: Row(
//                       children: [
//                         const Icon(
//                           Icons.add_circle_outline,
//                           color: primaryBlue,
//                         ),
//                         const SizedBox(width: 8),
//                         Text(
//                           'Add ${currentMode == FeatureMode.rent ? 'Rental' : 'Shipping'} Address',
//                           style: const TextStyle(
//                             color: primaryBlue,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // NEW: Payment Method Selection (Image 2 Feature)
//                   const Text(
//                     'Payment Method',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 10),

//                   // Payment Cards
//                   _buildPaymentMethodCard(
//                     'Credit / Debit Card',
//                     'Ending in 4242 (Visa)',
//                     Icons.credit_card,
//                     PaymentMethod.card,
//                     Colors.purple,
//                   ),
//                   _buildPaymentMethodCard(
//                     'PayPal',
//                     'Connect to PayPal account',
//                     Icons.payments,
//                     PaymentMethod.paypal,
//                     const Color(0xFF003087),
//                   ),
//                   _buildPaymentMethodCard(
//                     'Apple Pay',
//                     'Pay via Touch ID',
//                     Icons.apple,
//                     PaymentMethod.applePay,
//                     Colors.black,
//                   ),

//                   const SizedBox(height: 20),

//                   // Action Section (Date/Delivery)
//                   _buildActionSection(),
//                 ],
//               ),
//             ),
//           ),
//           _buildFooter(context),
//         ],
//       ),
//     );
//   }
// }

// // --- MAIN APP ENTRY POINT ---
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
//       title: 'E-Commerce Flow',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primarySwatch: Colors.blue,
//       ),
//       home: const CartScreen(),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// // --- Placeholder for Payment Screen (Required for Navigator) ---
// class CheckoutDetailsScreen extends StatelessWidget {
//   const CheckoutDetailsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Payment Details'),
//         backgroundColor: primaryBlue, // Using your defined primary color
//         foregroundColor: Colors.white,
//       ),
//       body: const Center(
//         child: Text(
//           'This is the next screen (Payment/Checkout Details)',
//           style: TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// }

// // --- SHARED CONSTANTS ---
// const Color primaryBlue = Color(0xFF1E88E5); // Your defined primary blue
// const Color screenBackgroundColor = Color(0xFFF5F5F5); // Light grey background
// const Color cardColor = Colors.white; // White for cards

// // --- Mock Data Structures ---
// class OrderItem {
//   final String imageUrl; // Placeholder for future images
//   final String name;
//   final String category;
//   final double price;

//   OrderItem({
//     required this.imageUrl,
//     required this.name,
//     required this.category,
//     required this.price,
//   });
// }

// // Mock Order List (from Image 2)
// final List<OrderItem> mockOrderItems = [
//   OrderItem(
//       imageUrl: 'assets/monstera.png',
//       name: 'Monstera Deliciosa Plant',
//       category: 'Indoor',
//       price: 25.00),
//   OrderItem(
//       imageUrl: 'assets/watermelon.png',
//       name: 'Watermelon Peperomia',
//       category: 'Indoor',
//       price: 25.00),
//   OrderItem(
//       imageUrl: 'assets/calathea.png',
//       name: 'Calathea Medallion',
//       category: 'Indoor',
//       price: 25.00),
// ];

// // --- 1. Custom Status Bar (Remodelled for Image 2 Look) ---
// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;
//   final bool showMoreIcon; // Added to control the ... icon

//   const CustomStatusBar({
//     required this.title,
//     this.onBack,
//     this.showMoreIcon = true,
//     Key? key,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final double osStatusHeight = MediaQuery.of(context).padding.top;

//     // Dark icons for light background as in Image 2
//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarIconBrightness: Brightness.dark,
//         statusBarBrightness: Brightness.light,
//         statusBarColor: Colors.transparent,
//       ),
//     );

//     return Container(
//       color: cardColor, // White background as in Image 2
//       padding: EdgeInsets.only(
//         top: osStatusHeight + 5,
//         left: 20,
//         right: 20,
//         bottom: 15,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // 1. Simulated System Bar (time, notch, icons) - Keeping light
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
//                       color: Colors.black, // Dark time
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
//                         color: Colors.black, // Dark icons
//                         size: 18,
//                       ),
//                       SizedBox(width: 4),
//                       Icon(Icons.wifi, color: Colors.black, size: 18),
//                       SizedBox(width: 4),
//                       Icon(Icons.battery_full, color: Colors.black, size: 18),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 10),

//           // 2. Header Row (Back, Title, More) - Remodelled for Image 2
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               GestureDetector(
//                 onTap: onBack,
//                 child: const Icon(
//                   Icons.arrow_back, // Simple back arrow
//                   color: Colors.black,
//                   size: 26,
//                 ),
//               ),
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                   color: Colors.black,
//                 ),
//               ),
//               // Conditional rendering for the more_vert icon as it's not in Image 2
//               showMoreIcon
//                   ? const Icon(Icons.more_vert, color: Colors.black)
//                   : const SizedBox(width: 26), // Keep spacing consistent
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- 2. MAIN CART/CHECKOUT SCREEN (Remodelled for Image 2 Layout) ---
// class CartScreen extends StatefulWidget {
//   const CartScreen({Key? key}) : super(key: key);
//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   // We can still keep featureMode logic if needed for other screens,
//   // but for THIS screen, we're strictly following Image 2 layout.
//   // FeatureMode currentMode = FeatureMode.buy; // Assuming "buy" for this cart example

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           // Custom Status Bar (Image 2 style: light background, dark icons)
//           CustomStatusBar(
//             title: 'Checkout',
//             onBack: () => Navigator.maybePop(context),
//             showMoreIcon: false, // Image 2 doesn't have the more_vert icon
//           ),

//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // --- Shipping Address Section (Image 2 style) ---
//                   const Text(
//                     'Shipping Address',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   Card(
//                     color: cardColor,
//                     margin: EdgeInsets.zero,
//                     elevation: 0.5,
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Row(
//                         children: [
//                           Icon(Icons.location_on, color: Colors.grey.shade700),
//                           const SizedBox(width: 15),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Home',
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     color: Colors.black87,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   '1901 Thornridge Cir. Shiloh, Hawaii\n81063',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           TextButton(
//                             onPressed: () {
//                               print('Change Home Address');
//                             },
//                             child: const Text(
//                               'CHANGE',
//                               style: TextStyle(
//                                   color: primaryBlue, // Your defined blue
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 12),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),

//                   // --- Choose Shipping Type Section (Image 2 style) ---
//                   const Text(
//                     'Choose Shipping Type',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   Card(
//                     color: cardColor,
//                     margin: EdgeInsets.zero,
//                     elevation: 0.5,
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Row(
//                         children: [
//                           Icon(Icons.delivery_dining,
//                               color: Colors.grey.shade700),
//                           const SizedBox(width: 15),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Economy',
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     color: Colors.black87,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   'Estimated Arrival  22 December\n2023',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           TextButton(
//                             onPressed: () {
//                               print('Change Shipping Type');
//                             },
//                             child: const Text(
//                               'CHANGE',
//                               style: TextStyle(
//                                   color: primaryBlue, // Your defined blue
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 12),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),

//                   // --- Order List Section (Image 2 style) ---
//                   const Text(
//                     'Order List',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 15),

//                   // Dynamically build order items
//                   ...mockOrderItems.map((item) => Padding(
//                         padding: const EdgeInsets.only(bottom: 12.0),
//                         child: Card(
//                           color: cardColor,
//                           margin: EdgeInsets.zero,
//                           elevation: 0.5,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           child: Padding(
//                             padding: const EdgeInsets.all(12.0),
//                             child: Row(
//                               children: [
//                                 // Placeholder for item image (empty box as in Image 2)
//                                 Container(
//                                   width: 60,
//                                   height: 60,
//                                   decoration: BoxDecoration(
//                                     color: screenBackgroundColor,
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   // child: Image.asset(item.imageUrl, fit: BoxFit.cover), // Uncomment if you add assets
//                                 ),
//                                 const SizedBox(width: 15),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         item.name,
//                                         style: const TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 16,
//                                           color: Colors.black87,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 4),
//                                       Text(
//                                         item.category,
//                                         style: TextStyle(
//                                           fontSize: 14,
//                                           color: Colors.grey.shade600,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Text(
//                                   '\$${item.price.toStringAsFixed(2)}',
//                                   style: const TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     color: Colors.black87,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       )),
//                 ],
//               ),
//             ),
//           ),

//           // --- Bottom "Continue to Payment" Button (Image 2 style) ---
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//             decoration: const BoxDecoration(
//               color: cardColor, // White footer as in Image 2
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black12,
//                   blurRadius: 10,
//                   offset: Offset(0, -2),
//                 ),
//               ],
//             ),
//             child: SafeArea(
//               child: SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     // Navigate to CheckoutDetailsScreen (your payment screen)
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const CheckoutDetailsScreen(),
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: primaryBlue, // Your defined blue
//                     padding: const EdgeInsets.symmetric(vertical: 18),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: const Text(
//                     'Continue to Payment',
//                     style: TextStyle(
//                       fontSize: 18,
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- MAIN APP ENTRY POINT ---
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
//       title: 'E-Commerce Flow',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primarySwatch: Colors.blue,
//       ),
//       home: const CartScreen(),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'payment_screen.dart';
// import 'shipping_adress_screen.dart';

// // --- SHARED CONSTANTS ---
// const Color primaryBlue = Color(0xFF1E88E5); // Your defined primary blue
// const Color screenBackgroundColor = Color(0xFFF5F5F5); // Light grey background
// const Color cardColor = Colors.white; // White for cards

// // --- PLACEHOLDER SCREENS (from previous code) ---

// // --- MOCK DATA STRUCTURES ---
// class OrderItem {
//   final String imageUrl;
//   final String name;
//   final String category;
//   final double price;

//   OrderItem({
//     required this.imageUrl,
//     required this.name,
//     required this.category,
//     required this.price,
//   });
// }

// // Mock Order List (from Image 2)
// final List<OrderItem> mockOrderItems = [
//   OrderItem(
//     imageUrl: 'assets/monstera.png',
//     name: 'Monstera Deliciosa Plant',
//     category: 'Indoor',
//     price: 25.00,
//   ),
//   OrderItem(
//     imageUrl: 'assets/watermelon.png',
//     name: 'Watermelon Peperomia',
//     category: 'Indoor',
//     price: 25.00,
//   ),
//   OrderItem(
//     imageUrl: 'assets/calathea.png',
//     name: 'Calathea Medallion',
//     category: 'Indoor',
//     price: 25.00,
//   ),
// ];

// // Mock Shipping Options (for ChooseShippingScreen - Image 3)
// enum ShippingType { economy, regular, express }

// class ShippingOption {
//   final ShippingType type;
//   final String title;
//   final String estimatedArrival;
//   final double price;
//   final IconData icon;

//   ShippingOption({
//     required this.type,
//     required this.title,
//     required this.estimatedArrival,
//     required this.price,
//     required this.icon,
//   });
// }

// final List<ShippingOption> mockShippingOptions = [
//   ShippingOption(
//     type: ShippingType.economy,
//     title: 'Economy',
//     estimatedArrival: '22 Dec 2023',
//     price: 25.00,
//     icon: Icons.inventory_2_outlined,
//   ),
//   ShippingOption(
//     type: ShippingType.regular,
//     title: 'Regular',
//     estimatedArrival: '21 Dec 2023',
//     price: 35.00,
//     icon: Icons.delivery_dining,
//   ),
//   ShippingOption(
//     type: ShippingType.express,
//     title: 'Express',
//     estimatedArrival: '20 Dec',
//     price: 45.00,
//     icon: Icons.local_shipping_outlined,
//   ),
// ];

// // --- 1. Custom Status Bar (Shared between screens) ---
// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;
//   final bool showMoreIcon;

//   const CustomStatusBar({
//     required this.title,
//     this.onBack,
//     this.showMoreIcon = true,
//     Key? key,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final double osStatusHeight = MediaQuery.of(context).padding.top;

//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarIconBrightness: Brightness.dark,
//         statusBarBrightness: Brightness.light,
//         statusBarColor: Colors.transparent,
//       ),
//     );

//     return Container(
//       color: cardColor,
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
//                       color: Colors.black,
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
//                         color: Colors.black,
//                         size: 18,
//                       ),
//                       SizedBox(width: 4),
//                       Icon(Icons.wifi, color: Colors.black, size: 18),
//                       SizedBox(width: 4),
//                       Icon(Icons.battery_full, color: Colors.black, size: 18),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               GestureDetector(
//                 onTap: onBack,
//                 child: const Icon(
//                   Icons.arrow_back,
//                   color: Colors.black,
//                   size: 26,
//                 ),
//               ),
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                   color: Colors.black,
//                 ),
//               ),
//               showMoreIcon
//                   ? const Icon(Icons.more_vert, color: Colors.black)
//                   : const SizedBox(width: 26),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- 2. CHOOSE SHIPPING SCREEN (NEW - Based on Image 3) ---
// class ChooseShippingScreen extends StatefulWidget {
//   final ShippingType initialSelectedType; // To pre-select on load

//   const ChooseShippingScreen({
//     super.key,
//     this.initialSelectedType = ShippingType.economy,
//   });

//   @override
//   State<ChooseShippingScreen> createState() => _ChooseShippingScreenState();
// }

// class _ChooseShippingScreenState extends State<ChooseShippingScreen> {
//   late ShippingType _selectedShippingType;

//   @override
//   void initState() {
//     super.initState();
//     _selectedShippingType = widget.initialSelectedType;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: 'Choose Shipping',
//             onBack: () => Navigator.pop(context, _selectedShippingType),
//             showMoreIcon: false,
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 children: mockShippingOptions.map((option) {
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 15.0),
//                     child: Card(
//                       color: cardColor,
//                       elevation: 0.5,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: InkWell(
//                         // Use InkWell for better tap feedback
//                         onTap: () {
//                           setState(() {
//                             _selectedShippingType = option.type;
//                           });
//                         },
//                         child: Padding(
//                           padding: const EdgeInsets.all(16.0),
//                           child: Row(
//                             children: [
//                               Icon(option.icon, color: Colors.grey.shade700),
//                               const SizedBox(width: 15),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       option.title,
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 16,
//                                         color: Colors.black87,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       'Estimated Arrival ${option.estimatedArrival}',
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Colors.grey.shade600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               Text(
//                                 '\$${option.price.toStringAsFixed(2)}',
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                   color: Colors.black87,
//                                 ),
//                               ),
//                               const SizedBox(width: 10),
//                               // Radio Button (Image 3 style)
//                               Radio<ShippingType>(
//                                 value: option.type,
//                                 groupValue: _selectedShippingType,
//                                 onChanged: (ShippingType? value) {
//                                   if (value != null) {
//                                     setState(() {
//                                       _selectedShippingType = value;
//                                     });
//                                   }
//                                 },
//                                 activeColor: primaryBlue,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- 3. UPDATED CART SCREEN (Previous code with navigation to ChooseShippingScreen) ---
// class CartScreen extends StatefulWidget {
//   const CartScreen({Key? key}) : super(key: key);
//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   // Keeping track of selected shipping type to display it back on CartScreen
//   ShippingOption _selectedShippingOption =
//       mockShippingOptions.first; // Default to Economy

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: 'Checkout',
//             onBack: () => Navigator.maybePop(context),
//             showMoreIcon: false,
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // --- Shipping Address Section ---
//                   const Text(
//                     'Shipping Address',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   Card(
//                     color: cardColor,
//                     margin: EdgeInsets.zero,
//                     elevation: 0.5,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Row(
//                         children: [
//                           Icon(Icons.location_on, color: Colors.grey.shade700),
//                           const SizedBox(width: 15),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Home',
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     color: Colors.black87,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   '1901 Thornridge Cir. Shiloh, Hawaii\n81063',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           TextButton(
//                             onPressed: () async {
//                               final newShippingType =
//                                   await Navigator.push<ShippingType>(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) =>
//                                           ShippingAddressScreen(
//                                             // initialSelectedType:
//                                             //     _selectedShippingOption.type,
//                                           ),
//                                     ),
//                                   );

//                               if (newShippingType != null) {
//                                 setState(() {
//                                   _selectedShippingOption = mockShippingOptions
//                                       .firstWhere(
//                                         (option) =>
//                                             option.type == newShippingType,
//                                       );
//                                 });
//                               }
//                             },
//                             child: const Text(
//                               'CHANGE',
//                               style: TextStyle(
//                                 color: primaryBlue,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                   const Text(
//                     'Choose Shipping Type',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   Card(
//                     color: cardColor,
//                     margin: EdgeInsets.zero,
//                     elevation: 0.5,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Row(
//                         children: [
//                           Icon(
//                             _selectedShippingOption.icon,
//                             color: Colors.grey.shade700,
//                           ),
//                           const SizedBox(width: 15),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   _selectedShippingOption.title,
//                                   style: const TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     color: Colors.black87,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   'Estimated Arrival ${_selectedShippingOption.estimatedArrival}',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           TextButton(
//                             onPressed: () async {
//                               final newShippingType =
//                                   await Navigator.push<ShippingType>(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) =>
//                                           ChooseShippingScreen(
//                                             initialSelectedType:
//                                                 _selectedShippingOption.type,
//                                           ),
//                                     ),
//                                   );

//                               if (newShippingType != null) {
//                                 setState(() {
//                                   _selectedShippingOption = mockShippingOptions
//                                       .firstWhere(
//                                         (option) =>
//                                             option.type == newShippingType,
//                                       );
//                                 });
//                               }
//                             },
//                             child: const Text(
//                               'CHANGE',
//                               style: TextStyle(
//                                 color: primaryBlue,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                   const Text(
//                     'Order List',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   ...mockOrderItems.map(
//                     (item) => Padding(
//                       padding: const EdgeInsets.only(bottom: 12.0),
//                       child: Card(
//                         color: cardColor,
//                         margin: EdgeInsets.zero,
//                         elevation: 0.5,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Row(
//                             children: [
//                               Container(
//                                 width: 60,
//                                 height: 60,
//                                 decoration: BoxDecoration(
//                                   color: screenBackgroundColor,
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                               ),
//                               const SizedBox(width: 15),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       item.name,
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 16,
//                                         color: Colors.black87,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       item.category,
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Colors.grey.shade600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               Text(
//                                 '\$${item.price.toStringAsFixed(2)}',
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                   color: Colors.black87,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//             decoration: const BoxDecoration(
//               color: cardColor,
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black12,
//                   blurRadius: 10,
//                   offset: Offset(0, -2),
//                 ),
//               ],
//             ),
//             child: SafeArea(
//               child: SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const CheckoutDetailsScreen(),
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: primaryBlue,
//                     padding: const EdgeInsets.symmetric(vertical: 18),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: const Text(
//                     'Continue to Payment',
//                     style: TextStyle(
//                       fontSize: 18,
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// 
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
//       title: 'E-Commerce Flow',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primarySwatch: Colors.blue,
//       ),
//       home: const CartScreen(),
//     );
//   }
// }
// correct code ha exact bss yh hardcode color ma ha jis wajha sy comment kia ha 
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'payment_screen.dart';
// import 'shipping_adress_screen.dart';
// const Color primaryBlue = Color(
//   0xFF1565C0,
// ); 
// const Color screenBackgroundColor = Color(0xFFF5F5F5); 
// const Color cardColor = Colors.white;
// class OrderItem {
//   final String imageUrl;
//   final String name;
//   final String category;
//   final double price;

//   OrderItem({
//     required this.imageUrl,
//     required this.name,
//     required this.category,
//     required this.price,
//   });
// }

// final List<OrderItem> mockOrderItems = [
//   OrderItem(
//     imageUrl: 'assets/monstera.png',
//     name: 'Monstera Deliciosa Plant',
//     category: 'Indoor',
//     price: 25.00,
//   ),
//   OrderItem(
//     imageUrl: 'assets/watermelon.png',
//     name: 'Watermelon Peperomia',
//     category: 'Indoor',
//     price: 25.00,
//   ),
//   OrderItem(
//     imageUrl: 'assets/calathea.png',
//     name: 'Calathea Medallion',
//     category: 'Indoor',
//     price: 25.00,
//   ),
// ];

// // --- Shipping Options ---
// enum ShippingType { economy, regular, express }

// class ShippingOption {
//   final ShippingType type;
//   final String title;
//   final String estimatedArrival;
//   final double price;
//   final IconData icon;

//   ShippingOption({
//     required this.type,
//     required this.title,
//     required this.estimatedArrival,
//     required this.price,
//     required this.icon,
//   });
// }

// final List<ShippingOption> mockShippingOptions = [
//   ShippingOption(
//     type: ShippingType.economy,
//     title: 'Economy',
//     estimatedArrival: '22 Dec 2023',
//     price: 25.00,
//     icon: Icons.inventory_2_outlined,
//   ),
//   ShippingOption(
//     type: ShippingType.regular,
//     title: 'Regular',
//     estimatedArrival: '21 Dec 2023',
//     price: 35.00,
//     icon: Icons.delivery_dining,
//   ),
//   ShippingOption(
//     type: ShippingType.express,
//     title: 'Express',
//     estimatedArrival: '20 Dec',
//     price: 45.00,
//     icon: Icons.local_shipping_outlined,
//   ),
// ];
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

// class ChooseShippingScreen extends StatefulWidget {
//   final ShippingType initialSelectedType;

//   const ChooseShippingScreen({
//     super.key,
//     this.initialSelectedType = ShippingType.economy,
//   });

//   @override
//   State<ChooseShippingScreen> createState() => _ChooseShippingScreenState();
// }

// class _ChooseShippingScreenState extends State<ChooseShippingScreen> {
//   late ShippingType _selectedShippingType;

//   @override
//   void initState() {
//     super.initState();
//     _selectedShippingType = widget.initialSelectedType;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: 'Choose Shipping',
//             onBack: () => Navigator.pop(context, _selectedShippingType),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 children: mockShippingOptions.map((option) {
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 15.0),
//                     child: Card(
//                       color: cardColor,
//                       elevation: 0.5,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: InkWell(
//                         onTap: () {
//                           setState(() {
//                             _selectedShippingType = option.type;
//                           });
//                         },
//                         child: Padding(
//                           padding: const EdgeInsets.all(16.0),
//                           child: Row(
//                             children: [
//                               Icon(option.icon, color: Colors.grey.shade700),
//                               const SizedBox(width: 15),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       option.title,
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 16,
//                                         color: Colors.black87,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       'Estimated Arrival ${option.estimatedArrival}',
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Colors.grey.shade600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               Text(
//                                 '\$${option.price.toStringAsFixed(2)}',
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                   color: Colors.black87,
//                                 ),
//                               ),
//                               Radio<ShippingType>(
//                                 value: option.type,
//                                 groupValue: _selectedShippingType,
//                                 onChanged: (value) {
//                                   if (value != null) {
//                                     setState(() {
//                                       _selectedShippingType = value;
//                                     });
//                                   }
//                                 },
//                                 activeColor: primaryBlue,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// class CartScreen extends StatefulWidget {
//   const CartScreen({Key? key}) : super(key: key);
//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   ShippingOption _selectedShippingOption = mockShippingOptions.first;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: 'Checkout',
//             onBack: () => Navigator.maybePop(context),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Shipping Address',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   Card(
//                     color: cardColor,
//                     elevation: 0.5,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Row(
//                         children: [
//                           Icon(Icons.location_on, color: Colors.grey.shade700),
//                           const SizedBox(width: 15),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Home',
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     color: Colors.black87,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   '1901 Thornridge Cir. Shiloh, Hawaii\n81063',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           TextButton(
//                             onPressed: () async {
//                               await Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       const ShippingAddressScreen(),
//                                 ),
//                               );
//                             },
//                             child: const Text(
//                               'CHANGE',
//                               style: TextStyle(
//                                 color: primaryBlue,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),

//                   const Text(
//                     'Choose Shipping Type',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   Card(
//                     color: cardColor,
//                     elevation: 0.5,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Row(
//                         children: [
//                           Icon(
//                             _selectedShippingOption.icon,
//                             color: Colors.grey.shade700,
//                           ),
//                           const SizedBox(width: 15),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   _selectedShippingOption.title,
//                                   style: const TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16,
//                                     color: Colors.black87,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   'Estimated Arrival ${_selectedShippingOption.estimatedArrival}',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Colors.grey.shade600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           TextButton(
//                             onPressed: () async {
//                               final newShippingType =
//                                   await Navigator.push<ShippingType>(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) =>
//                                           ChooseShippingScreen(
//                                             initialSelectedType:
//                                                 _selectedShippingOption.type,
//                                           ),
//                                     ),
//                                   );

//                               if (newShippingType != null) {
//                                 setState(() {
//                                   _selectedShippingOption = mockShippingOptions
//                                       .firstWhere(
//                                         (option) =>
//                                             option.type == newShippingType,
//                                       );
//                                 });
//                               }
//                             },
//                             child: const Text(
//                               'CHANGE',
//                               style: TextStyle(
//                                 color: primaryBlue,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),

//                   const Text(
//                     'Order List',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   ...mockOrderItems.map(
//                     (item) => Padding(
//                       padding: const EdgeInsets.only(bottom: 12.0),
//                       child: Card(
//                         color: cardColor,
//                         elevation: 0.5,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Row(
//                             children: [
//                               Container(
//                                 width: 60,
//                                 height: 60,
//                                 decoration: BoxDecoration(
//                                   color: screenBackgroundColor,
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                               ),
//                               const SizedBox(width: 15),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       item.name,
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 16,
//                                         color: Colors.black87,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       item.category,
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Colors.grey.shade600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               Text(
//                                 '\$${item.price.toStringAsFixed(2)}',
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                   color: Colors.black87,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//             decoration: const BoxDecoration(
//               color: cardColor,
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black12,
//                   blurRadius: 10,
//                   offset: Offset(0, -2),
//                 ),
//               ],
//             ),
//             child: SafeArea(
//               child: SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const CheckoutDetailsScreen(),
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: primaryBlue,
//                     padding: const EdgeInsets.symmetric(vertical: 18),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: const Text(
//                     'Continue to Payment',
//                     style: TextStyle(
//                       fontSize: 18,
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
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
//       title: 'E-Commerce Flow',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primarySwatch: Colors.blue,
//       ),
//       home: const CartScreen(),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'payment_screen.dart';
import 'shipping_adress_screen.dart';
import '/features/auth/presentation/theme/color.dart'; // ✅ import theme colors

class OrderItem {
  final String imageUrl;
  final String name;
  final String category;
  final double price;

  OrderItem({
    required this.imageUrl,
    required this.name,
    required this.category,
    required this.price,
  });
}

final List<OrderItem> mockOrderItems = [
  OrderItem(
    imageUrl: 'assets/monstera.png',
    name: 'Monstera Deliciosa Plant',
    category: 'Indoor',
    price: 25.00,
  ),
  OrderItem(
    imageUrl: 'assets/watermelon.png',
    name: 'Watermelon Peperomia',
    category: 'Indoor',
    price: 25.00,
  ),
  OrderItem(
    imageUrl: 'assets/calathea.png',
    name: 'Calathea Medallion',
    category: 'Indoor',
    price: 25.00,
  ),
];

// --- Shipping Options ---
enum ShippingType { economy, regular, express }

class ShippingOption {
  final ShippingType type;
  final String title;
  final String estimatedArrival;
  final double price;
  final IconData icon;

  ShippingOption({
    required this.type,
    required this.title,
    required this.estimatedArrival,
    required this.price,
    required this.icon,
  });
}

final List<ShippingOption> mockShippingOptions = [
  ShippingOption(
    type: ShippingType.economy,
    title: 'Economy',
    estimatedArrival: '22 Dec 2023',
    price: 25.00,
    icon: Icons.inventory_2_outlined,
  ),
  ShippingOption(
    type: ShippingType.regular,
    title: 'Regular',
    estimatedArrival: '21 Dec 2023',
    price: 35.00,
    icon: Icons.delivery_dining,
  ),
  ShippingOption(
    type: ShippingType.express,
    title: 'Express',
    estimatedArrival: '20 Dec',
    price: 45.00,
    icon: Icons.local_shipping_outlined,
  ),
];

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
            children: const [
              Expanded(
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
              Expanded(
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
              Flexible(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: white,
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

class ChooseShippingScreen extends StatefulWidget {
  final ShippingType initialSelectedType;
  const ChooseShippingScreen({
    super.key,
    this.initialSelectedType = ShippingType.economy,
  });

  @override
  State<ChooseShippingScreen> createState() => _ChooseShippingScreenState();
}

class _ChooseShippingScreenState extends State<ChooseShippingScreen> {
  late ShippingType _selectedShippingType;

  @override
  void initState() {
    super.initState();
    _selectedShippingType = widget.initialSelectedType;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream, // ✅ replaced
      body: Column(
        children: [
          CustomStatusBar(
            title: 'Choose Shipping',
            onBack: () => Navigator.pop(context, _selectedShippingType),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: mockShippingOptions.map((option) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: Card(
                      color: white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0.5,
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _selectedShippingType = option.type;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              Icon(option.icon, color: grey),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      option.title,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: black,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Estimated Arrival ${option.estimatedArrival}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '\$${option.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: black,
                                ),
                              ),
                              Radio<ShippingType>(
                                value: option.type,
                                groupValue: _selectedShippingType,
                                onChanged: (value) {
                                  if (value != null) {
                                    setState(
                                      () => _selectedShippingType = value,
                                    );
                                  }
                                },
                                activeColor: burgundy,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- main CartScreen ---
class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  ShippingOption _selectedShippingOption = mockShippingOptions.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream, // ✅
      body: Column(
        children: [
          CustomStatusBar(
            title: 'Checkout',
            onBack: () => Navigator.maybePop(context),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Shipping Address',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: black,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Card(
                    color: white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0.5,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Icon(Icons.location_on, color: grey),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Home',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: black,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '1901 Thornridge Cir. Shiloh, Hawaii\n81063',
                                  style: TextStyle(fontSize: 14, color: grey),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const ShippingAddressScreen(),
                              ),
                            ),
                            child: const Text(
                              'CHANGE',
                              style: TextStyle(
                                color: burgundy,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Choose Shipping Type',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: black,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Card(
                    color: white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0.5,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Icon(_selectedShippingOption.icon, color: grey),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _selectedShippingOption.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: black,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Estimated Arrival ${_selectedShippingOption.estimatedArrival}',
                                  style: TextStyle(fontSize: 14, color: grey),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () async {
                              final newType =
                                  await Navigator.push<ShippingType>(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ChooseShippingScreen(
                                            initialSelectedType:
                                                _selectedShippingOption.type,
                                          ),
                                    ),
                                  );
                              if (newType != null) {
                                setState(() {
                                  _selectedShippingOption = mockShippingOptions
                                      .firstWhere((e) => e.type == newType);
                                });
                              }
                            },
                            child: const Text(
                              'CHANGE',
                              style: TextStyle(
                                color: burgundy,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Order List',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: black,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ...mockOrderItems.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Card(
                        color: white,
                        elevation: 0.5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: cream,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: black,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.category,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '\$${item.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            decoration: const BoxDecoration(
              color: white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CheckoutDetailsScreen(),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: burgundy,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Continue to Payment',
                    style: TextStyle(
                      fontSize: 18,
                      color: white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
