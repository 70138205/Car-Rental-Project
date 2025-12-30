
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// // --- DEFINING MISSING CONSTANTS AND COMPONENTS ---

// // Constants (Primary Blue and Screen Background Color)
// const Color primaryBlue = Color(0xFF1E88E5); // Example Blue
// const Color screenBackgroundColor = Color(0xFFF5F5F5); // Light Grey

// // 1. Custom Status Bar Widget
// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;

//   const CustomStatusBar({required this.title, this.onBack, Key? key})
//       : super(key: key);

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
//       color:
//           primaryBlue, // Header background color (The only intended blue section)
//       padding: EdgeInsets.only(
//         top: osStatusHeight + 5,
//         left: 20,
//         right: 20,
//         bottom: 15,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // 1. iPhone Status Bar Mimicry (Mock Time/Signal)
//           Row(
//             // Changed mainAxisAlignment to center the notch using Spacers
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Time (Far Left)
//               const Text(
//                 '9:41',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 15,
//                   height: 1.0,
//                 ),
//               ),

//               // Spacer 1: Pushes Notch to Center
//               const Spacer(),

//               // Notch (Center) - Fixed width 100
//               Container(
//                 width: 100,
//                 height: 25,
//                 decoration: BoxDecoration(
//                   color: Colors.black,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//               ),

//               // Spacer 2: Pushes Icons to Far Right
//               const Spacer(),

//               // Icons (Far Right)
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

//           // 2. Checkout Header Content
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // Back Button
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
//               // Title
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                   color: Colors.white,
//                 ),
//               ),
//               // More options button
//               const Icon(Icons.more_vert, color: Colors.white),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- END OF MISSING COMPONENTS ---

// class CheckoutDetailsScreen extends StatelessWidget {
//   const CheckoutDetailsScreen({Key? key}) : super(key: key);

//   // Helper for Price/Fee rows
//   Widget _buildPriceRow(String label, String amount, {bool isTotal = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: isTotal ? 18 : 16,
//               fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//               color: isTotal ? Colors.black : Colors.black87,
//             ),
//           ),
//           Text(
//             amount,
//             style: TextStyle(
//               fontSize: isTotal ? 18 : 16,
//               fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//               color: isTotal ? primaryBlue : Colors.black54,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Helper for input fields within the Payment Information Card (inner card for input)
//   Widget _buildPaymentField({required String label,  required String value}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(top: 8.0, left: 5),
//           child: Text(
//             label,
//             // Label is now bold and black
//             style: const TextStyle(
//               color: Colors.black,
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         Card(
//           // This inner Card acts as the white input field background
//           color: Colors.white,
//           margin: const EdgeInsets.only(top: 8, bottom: 15),
//           elevation: 0, // No elevation for the inner card
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//             side: BorderSide(
//               color: Colors.black.withOpacity(0.1),
//               width: 1,
//             ), // Optional border for definition
//           ),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
//             child: Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 16,
//                 // Value is now normal weight (not bold) and black
//                 fontWeight: FontWeight.normal,
//                 color: Colors.black,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // Helper to build the section title *inside* the main Card
//   Widget _buildCardTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 15.0),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//           color: Colors.black,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // FIX: Ensure the entire background (especially behind the footer) is light grey.
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           // 1. Custom Status Bar & Header (Checkout Details) - This is blue
//           CustomStatusBar(
//             title: 'Checkout Details',
//             // Use Navigator.pop for simplicity in a single screen file
//             onBack: () => Navigator.maybePop(context),
//           ),

//           Container(height: 1, color: Colors.black.withOpacity(0.05)),

//           // 2. SCROLLABLE CONTENT (CARDS ARE WHITE)
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // --- Price Breakdown Card (Card 1) ---
//                   Card(
//                     color: Colors.white, // CARD COLOR IS WHITE
//                     margin: EdgeInsets.zero,
//                     elevation: 1,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Card Title
//                           _buildCardTitle('Price Breakdown'),

//                           // Car Summary Row
//                           Row(
//                             children: [
//                               // Placeholder for image
//                               Container(
//                                 width: 60,
//                                 height: 40,
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey.shade200,
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: const Center(
//                                   child: Text(
//                                     "Car",
//                                     style: TextStyle(
//                                       color: Colors.black54,
//                                       fontSize: 10,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 15),
//                               const Expanded(
//                                 child: Column(
//                                   crossAxisAlignment:
//                                       CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       'Jeep Recon',
//                                       style: TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     Text(
//                                       'For Sale',
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         color: Colors.black54,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               TextButton(
//                                 onPressed: () {},
//                                 child: Text(
//                                   'Change',
//                                   style: TextStyle(
//                                     color: primaryBlue,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const Divider(height: 30, thickness: 1),

//                           // Price Rows
//                           _buildPriceRow('Car Rental (3 days)', '\$300'),
//                           _buildPriceRow('Shipping Fee', '\$50'),
//                           _buildPriceRow('Taxes & Fees', '\$25'),

//                           const Divider(height: 30, thickness: 1),

//                           // Total Row
//                           _buildPriceRow('Total', '\$375', isTotal: true),
//                         ],
//                       ),
//                     ),
//                   ),

//                   // Spacer between the two main cards
//                   const SizedBox(height: 20),

//                   // --- Payment Information Card (Card 2) ---
//                   Card(
//                     color: Colors.white, // CARD COLOR IS WHITE
//                     margin: EdgeInsets.zero,
//                     elevation: 1,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 20.0,
//                         vertical: 20.0,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Card Title
//                           _buildCardTitle('Payment Information'),

//                           // Cardholder Name
//                           _buildPaymentField(
//                             label: 'Cardholder Name',
//                             value: 'Austin Martin',
//                           ),

//                           // Card Number
//                           _buildPaymentField(
//                             label: 'Card Number',
//                             value: '•••• •••• •••• 4242',
//                           ),

//                           // Expiry & CVC in one row
//                           Row(
//                             children: [
//                               // Expiry
//                               Expanded(
//                                 child: _buildPaymentField(
//                                   label: 'Expiry Date',
//                                   value: '12/26',
//                                 ),
//                               ),
//                               const SizedBox(width: 20),
//                               // CVC
//                               Expanded(
//                                 child: _buildPaymentField(
//                                   label: 'CVC',
//                                   value: '•••',
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),

//       // --- FIXED FOOTER (Total Price & Reserve Button) ---
//       bottomNavigationBar: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//         decoration: const BoxDecoration(
//           color: Colors.white, // White footer background
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//           boxShadow: [
//              BoxShadow(
//               color: Colors.black12,
//               blurRadius: 10,
//               spreadRadius: 1,
//               offset: Offset(0, -2),
//             ),
//           ],
//         ),
//         child: SafeArea(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Total Price Row (Dark Footer Style)
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Total Price',
//                     style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87),
//                   ),
//                   Text(
//                     // Using the breakdown total for consistency.
//                     '\$375',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: primaryBlue // Primary blue price
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 15),
//               // Reserve Now Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     print("Reserving Car Now...");
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: primaryBlue,
//                     padding: const EdgeInsets.symmetric(vertical: 18),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: const Text(
//                     'Reserve Now',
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

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// // --- DEFINING MISSING CONSTANTS AND COMPONENTS ---

// // Constants (Primary Blue and Screen Background Color)
// const Color primaryBlue = Color(0xFF1E88E5); // Example Blue
// const Color screenBackgroundColor = Color(0xFFF5F5F5); // Light Grey

// // 1. Custom Status Bar Widget (Remains same as original code)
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
//         statusBarIconBrightness:
//             Brightness.light, // Icons (Time, Signal) will be white
//         statusBarBrightness:
//             Brightness.dark, // iOS status bar content will be light
//         statusBarColor: Colors.transparent,
//       ),
//     );

//     return Container(
//       color:
//           primaryBlue, // Header background color (The only intended blue section)
//       padding: EdgeInsets.only(
//         top: osStatusHeight + 5,
//         left: 20,
//         right: 20,
//         bottom: 15,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // 1. iPhone Status Bar Mimicry (Mock Time/Signal)
//           Row(
//             // Changed mainAxisAlignment to center the notch using Spacers
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Time (Far Left)
//               const Text(
//                 '9:41',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 15,
//                   height: 1.0,
//                 ),
//               ),

//               // Spacer 1: Pushes Notch to Center
//               const Spacer(),

//               // Notch (Center) - Fixed width 100
//               Container(
//                 width: 100,
//                 height: 25,
//                 decoration: BoxDecoration(
//                   color: Colors.black,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//               ),

//               // Spacer 2: Pushes Icons to Far Right
//               const Spacer(),

//               // Icons (Far Right)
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

//           // 2. Checkout Header Content
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // Back Button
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
//               // Title
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                   color: Colors.white,
//                 ),
//               ),
//               // More options button
//               const Icon(Icons.more_vert, color: Colors.white),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- END OF MISSING COMPONENTS ---

// // CONVERTED TO STATEFULWIDGET TO MANAGE RENT/BUY SELECTION
// class CheckoutDetailsScreen extends StatefulWidget {
//   const CheckoutDetailsScreen({Key? key}) : super(key: key);

//   @override
//   State<CheckoutDetailsScreen> createState() => _CheckoutDetailsScreenState();
// }

// class _CheckoutDetailsScreenState extends State<CheckoutDetailsScreen> {
//   // State to track the selected option: 'Rent' (default) or 'Buy'
//   String _selectedOption = 'Rent';

//   // --- Dynamic Pricing Logic (Mock Data) ---

//   // Mock data/logic based on selection
//   Map<String, dynamic> _getPriceDetails() {
//     if (_selectedOption == 'Rent') {
//       return {
//         'title': 'Car Rental (3 days)',
//         'price': 300.00,
//         'fees': {'Shipping Fee': 50.00, 'Taxes & Fees': 25.00},
//         'buttonText': 'Reserve Now',
//       };
//     } else {
//       // Buy option details (using mock high price for purchase)
//       return {
//         'title': 'Car Purchase Price',
//         'price': 28500.00,
//         'fees': {'Documentation Fee': 150.00, 'Taxes & Registration': 850.00},
//         'buttonText': 'Proceed to Purchase',
//       };
//     }
//   }

//   // Helper to calculate total
//   double _calculateTotal(Map<String, dynamic> details) {
//     double total = details['price'];
//     details['fees'].forEach((_, fee) {
//       total += fee;
//     });
//     return total;
//   }

//   // --- UI Helpers ---

//   // Helper for Price/Fee rows (same as original, but uses double for amount)
//   Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: isTotal ? 18 : 16,
//               fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//               color: isTotal ? Colors.black : Colors.black87,
//             ),
//           ),
//           Text(
//             '\$${amount.toStringAsFixed(2)}', // Format to currency
//             style: TextStyle(
//               fontSize: isTotal ? 18 : 16,
//               fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//               color: isTotal ? primaryBlue : Colors.black54,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Helper for input fields within the Payment Information Card (inner card for input)
//   // This remains the same as original
//   Widget _buildPaymentField({required String label, required String value}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(top: 8.0, left: 5),
//           child: Text(
//             label,
//             style: const TextStyle(
//               color: Colors.black,
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         Card(
//           color: Colors.white,
//           margin: const EdgeInsets.only(top: 8, bottom: 15),
//           elevation: 0,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//             side: BorderSide(color: Colors.black.withOpacity(0.1), width: 1),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
//             child: Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.normal,
//                 color: Colors.black,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // Helper to build the section title *inside* the main Card (same as original)
//   Widget _buildCardTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 15.0),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//           color: Colors.black,
//         ),
//       ),
//     );
//   }

//   // NEW: Custom Widget for Rent/Buy button design
//   Widget _OptionButton({
//     required String label,
//     required bool isSelected,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 15),
//         decoration: BoxDecoration(
//           color: isSelected ? primaryBlue : Colors.white,
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(
//             color: isSelected ? primaryBlue : primaryBlue.withOpacity(0.5),
//             width: 1,
//           ),
//         ),
//         child: Center(
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: isSelected ? Colors.white : primaryBlue,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // NEW: Row containing both Rent and Buy buttons
//   Widget _buildOptionSelector() {
//     return Padding(
//       padding: const EdgeInsets.only(top: 5, bottom: 20),
//       child: Row(
//         children: [
//           // Rent Button
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.only(right: 10),
//               child: _OptionButton(
//                 label: 'Rent',
//                 isSelected: _selectedOption == 'Rent',
//                 onTap: () => setState(() => _selectedOption = 'Rent'),
//               ),
//             ),
//           ),
//           // Buy Button
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.only(left: 10),
//               child: _OptionButton(
//                 label: 'Buy',
//                 isSelected: _selectedOption == 'Buy',
//                 onTap: () => setState(() => _selectedOption = 'Buy'),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final priceDetails = _getPriceDetails();
//     final totalPrice = _calculateTotal(priceDetails);

//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           // 1. Custom Status Bar & Header
//           CustomStatusBar(
//             title: 'Checkout Details',
//             onBack: () => Navigator.maybePop(context),
//           ),

//           Container(height: 1, color: Colors.black.withOpacity(0.05)),

//           // 2. SCROLLABLE CONTENT (CARDS ARE WHITE)
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // --- Price Breakdown Card (Card 1) ---
//                   Card(
//                     color: Colors.white, // CARD COLOR IS WHITE
//                     margin: EdgeInsets.zero,
//                     elevation: 1,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Card Title
//                           _buildCardTitle('Price Breakdown'),

//                           // Car Summary Row
//                           Row(
//                             children: [
//                               // Placeholder for image
//                               Container(
//                                 width: 60,
//                                 height: 40,
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey.shade200,
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: const Center(
//                                   child: Text(
//                                     "Car",
//                                     style: TextStyle(
//                                       color: Colors.black54,
//                                       fontSize: 10,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 15),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     const Text(
//                                       'Jeep Recon',
//                                       style: TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     Text(
//                                       _selectedOption == 'Rent'
//                                           ? 'For Rent'
//                                           : 'For Sale',
//                                       style: const TextStyle(
//                                         fontSize: 13,
//                                         color: Colors.black54,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               TextButton(
//                                 onPressed: () {},
//                                 child: Text(
//                                   'Change',
//                                   style: TextStyle(
//                                     color: primaryBlue,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const Divider(height: 30, thickness: 1),

//                           // Price Rows (Dynamic content)
//                           _buildPriceRow(
//                             priceDetails['title'] as String,
//                             priceDetails['price'] as double,
//                           ),

//                           // Fee Rows
//                           for (var feeEntry in priceDetails['fees'].entries)
//                             _buildPriceRow(
//                               feeEntry.key,
//                               feeEntry.value as double,
//                             ),

//                           const Divider(height: 30, thickness: 1),

//                           // Total Row
//                           _buildPriceRow('Total', totalPrice, isTotal: true),
//                         ],
//                       ),
//                     ),
//                   ),
                  

//                   // Spacer between the two main cards
//                   const SizedBox(height: 20),


//                   // --- Payment Information Card (Card 2) ---
//                   Card(
//                     color: Colors.white, // CARD COLOR IS WHITE
//                     margin: EdgeInsets.zero,
//                     elevation: 1,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 20.0,
//                         vertical: 20.0,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Card Title
//                           _buildCardTitle('Payment Information'),

//                           // NEW: Rent/Buy Option Selector
//                           _buildOptionSelector(),

//                           // Cardholder Name
//                           _buildPaymentField(
//                             label: 'Cardholder Name',
//                             value: 'Austin Martin',
//                           ),

//                           // Card Number
//                           _buildPaymentField(
//                             label: 'Card Number',
//                             value: '•••• •••• •••• 4242',
//                           ),

//                           // Expiry & CVC in one row
//                           Row(
//                             children: [
//                               // Expiry
//                               Expanded(
//                                 child: _buildPaymentField(
//                                   label: 'Expiry Date',
//                                   value: '12/26',
//                                 ),
//                               ),
//                               const SizedBox(width: 20),
//                               // CVC
//                               Expanded(
//                                 child: _buildPaymentField(
//                                   label: 'CVC',
//                                   value: '•••',
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),

//       // --- FIXED FOOTER (Total Price & Reserve Button) ---
//       bottomNavigationBar: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//         decoration: const BoxDecoration(
//           color: Colors.white, // White footer background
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
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Total Price Row (Dark Footer Style)
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Total Price',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   Text(
//                     '\$${totalPrice.toStringAsFixed(2)}', // Use dynamic total
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: primaryBlue, // Primary blue price
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 15),
//               // Reserve Now / Proceed to Purchase Button (Dynamic text)
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     print(
//                       "Initiating ${_selectedOption} transaction for \$${totalPrice.toStringAsFixed(2)}...",
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: primaryBlue,
//                     padding: const EdgeInsets.symmetric(vertical: 18),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: Text(
//                     priceDetails['buttonText'] as String, // Dynamic button text
//                     style: const TextStyle(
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
// import 'package:flutter/material.dart'; main code before color.dart
// import 'package:flutter/services.dart';
// import 'review_screen.dart';


// const Color primaryBlue = Color(0xFF1E88E5);
// const Color screenBackgroundColor = Color(0xFFF5F5F5);

// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;
//   final VoidCallback? onReviewSummary; 

//   const CustomStatusBar({
//     required this.title,
//     this.onBack,
//     this.onReviewSummary, 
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
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
 
//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: const [
//               Text(
//                 '9:41',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 15,
//                   height: 1.0,
//                 ),
//               ),
//               Spacer(),
//               SizedBox(
//                 width: 100,
//                 height: 25,
//                 child: DecoratedBox(
//                   decoration: BoxDecoration(
//                     color: Colors.black,
//                     borderRadius: BorderRadius.all(Radius.circular(20)),
//                   ),
//                 ),
//               ),
//               Spacer(),
//               Row(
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
//               GestureDetector(
//                 onTap: onReviewSummary,
//                 child: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.receipt_long,
//                     color: Colors.white,
//                     size: 22,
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


// class CheckoutDetailsScreen extends StatefulWidget {
//   const CheckoutDetailsScreen({Key? key}) : super(key: key);

//   @override
//   State<CheckoutDetailsScreen> createState() => _CheckoutDetailsScreenState();
// }

// class _CheckoutDetailsScreenState extends State<CheckoutDetailsScreen> {
//   String _selectedOption = 'Rent';

//   Map<String, dynamic> _getPriceDetails() {
//     if (_selectedOption == 'Rent') {
//       return {
//         'title': 'Car Rental (3 days)',
//         'price': 300.00,
//         'fees': {'Shipping Fee': 50.00, 'Taxes & Fees': 25.00},
//         'buttonText': 'Reserve Now',
//       };
//     } else {
//       return {
//         'title': 'Car Purchase Price',
//         'price': 28500.00,
//         'fees': {'Documentation Fee': 150.00, 'Taxes & Registration': 850.00},
//         'buttonText': 'Proceed to Purchase',
//       };
//     }
//   }

//   double _calculateTotal(Map<String, dynamic> details) {
//     double total = details['price'];
//     details['fees'].forEach((_, fee) => total += fee);
//     return total;
//   }

//   Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: isTotal ? 18 : 16,
//               fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//           Text(
//             '\$${amount.toStringAsFixed(2)}',
//             style: TextStyle(
//               fontSize: isTotal ? 18 : 16,
//               fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//               color: isTotal ? primaryBlue : Colors.black54,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCardTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 15.0),
//       child: Text(
//         title,
//         style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//       ),
//     );
//   }

//   Widget _buildPaymentField({required String label, required String value}) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(top: 8.0, left: 5),
//           child: Text(
//             label,
//             style: const TextStyle(
//               color: Colors.black,
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         Card(
//           color: Colors.white,
//           margin: const EdgeInsets.only(top: 8, bottom: 15),
//           elevation: 0,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//             side: BorderSide(color: Colors.black.withOpacity(0.1)),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
//             child: Text(value, style: const TextStyle(fontSize: 16)),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _OptionButton({
//     required String label,
//     required bool isSelected,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 15),
//         decoration: BoxDecoration(
//           color: isSelected ? primaryBlue : Colors.white,
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(
//             color: isSelected ? primaryBlue : primaryBlue.withOpacity(0.5),
//           ),
//         ),
//         child: Center(
//           child: Text(
//             label,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: isSelected ? Colors.white : primaryBlue,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildOptionSelector() {
//     return Padding(
//       padding: const EdgeInsets.only(top: 5, bottom: 20),
//       child: Row(
//         children: [
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.only(right: 10),
//               child: _OptionButton(
//                 label: 'Rent',
//                 isSelected: _selectedOption == 'Rent',
//                 onTap: () => setState(() => _selectedOption = 'Rent'),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.only(left: 10),
//               child: _OptionButton(
//                 label: 'Buy',
//                 isSelected: _selectedOption == 'Buy',
//                 onTap: () => setState(() => _selectedOption = 'Buy'),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   @override
//   Widget build(BuildContext context) {
//     final priceDetails = _getPriceDetails();
//     final totalPrice = _calculateTotal(priceDetails);

//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: 'Checkout Details',
//             onBack: () => Navigator.maybePop(context),
//             onReviewSummary: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const ReviewSummaryScreen(),
//                 ),
//               );
//             },
//           ),
//           Container(height: 1, color: Colors.black.withOpacity(0.05)),

//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Card(
//                     color: Colors.white,
//                     elevation: 1,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildCardTitle('Price Breakdown'),
//                           _buildPriceRow(
//                             priceDetails['title'],
//                             priceDetails['price'],
//                           ),
//                           for (var fee in priceDetails['fees'].entries)
//                             _buildPriceRow(fee.key, fee.value),
//                           const Divider(height: 30),
//                           _buildPriceRow('Total', totalPrice, isTotal: true),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),
//                   Card(
//                     color: Colors.white,
//                     elevation: 1,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildCardTitle('Payment Information'),
//                           _buildOptionSelector(),
//                           _buildPaymentField(
//                             label: 'Cardholder Name',
//                             value: 'Austin Martin',
//                           ),
//                           _buildPaymentField(
//                             label: 'Card Number',
//                             value: '•••• •••• •••• 4242',
//                           ),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: _buildPaymentField(
//                                   label: 'Expiry Date',
//                                   value: '12/26',
//                                 ),
//                               ),
//                               const SizedBox(width: 20),
//                               Expanded(
//                                 child: _buildPaymentField(
//                                   label: 'CVC',
//                                   value: '•••',
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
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
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Total Price',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   Text(
//                     '\$${totalPrice.toStringAsFixed(2)}',
//                     style: const TextStyle(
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
//                     print(
//                       "Initiating ${_selectedOption} transaction for \$${totalPrice.toStringAsFixed(2)}...",
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: primaryBlue,
//                     padding: const EdgeInsets.symmetric(vertical: 18),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: Text(
//                     priceDetails['buttonText'],
//                     style: const TextStyle(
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

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'review_screen.dart';
import '/features/auth/presentation/theme/color.dart'; 
 // centralized colors

class CustomStatusBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onReviewSummary;

  const CustomStatusBar({
    required this.title,
    this.onBack,
    this.onReviewSummary,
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '9:41',
                style: TextStyle(
                  color: white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  height: 1.0,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: 100,
                height: 25,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: black,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              const Spacer(),
              Row(
                children: const [
                  Icon(Icons.signal_cellular_4_bar, color: white, size: 18),
                  SizedBox(width: 4),
                  Icon(Icons.wifi, color: white, size: 18),
                  SizedBox(width: 4),
                  Icon(Icons.battery_full, color: white, size: 18),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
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
              GestureDetector(
                onTap: onReviewSummary,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.receipt_long, color: white, size: 22),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CheckoutDetailsScreen extends StatefulWidget {
  const CheckoutDetailsScreen({Key? key}) : super(key: key);

  @override
  State<CheckoutDetailsScreen> createState() => _CheckoutDetailsScreenState();
}

class _CheckoutDetailsScreenState extends State<CheckoutDetailsScreen> {
  String _selectedOption = 'Rent';

  Map<String, dynamic> _getPriceDetails() {
    if (_selectedOption == 'Rent') {
      return {
        'title': 'Car Rental (3 days)',
        'price': 300.00,
        'fees': {'Shipping Fee': 50.00, 'Taxes & Fees': 25.00},
        'buttonText': 'Reserve Now',
      };
    } else {
      return {
        'title': 'Car Purchase Price',
        'price': 28500.00,
        'fees': {'Documentation Fee': 150.00, 'Taxes & Registration': 850.00},
        'buttonText': 'Proceed to Purchase',
      };
    }
  }

  double _calculateTotal(Map<String, dynamic> details) {
    double total = details['price'];
    details['fees'].forEach((_, fee) => total += fee);
    return total;
  }

  Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: textColor,
            ),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? primaryColor : grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }

  Widget _buildPaymentField({required String label, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0, left: 5),
          child: Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Card(
          color: cardColor,
          margin: const EdgeInsets.only(top: 8, bottom: 15),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: black.withOpacity(0.1)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
            child: Text(
              value,
              style: TextStyle(fontSize: 16, color: textColor),
            ),
          ),
        ),
      ],
    );
  }

  Widget _OptionButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? primaryColor : primaryColor.withOpacity(0.5),
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? white : primaryColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionSelector() {
    return Padding(
      padding: const EdgeInsets.only(top: 5, bottom: 20),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: _OptionButton(
                label: 'Rent',
                isSelected: _selectedOption == 'Rent',
                onTap: () => setState(() => _selectedOption = 'Rent'),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: _OptionButton(
                label: 'Buy',
                isSelected: _selectedOption == 'Buy',
                onTap: () => setState(() => _selectedOption = 'Buy'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final priceDetails = _getPriceDetails();
    final totalPrice = _calculateTotal(priceDetails);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: [
          CustomStatusBar(
            title: 'Checkout Details',
            onBack: () => Navigator.maybePop(context),
            onReviewSummary: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ReviewSummaryScreen(),
                ),
              );
            },
          ),
          Container(height: 1, color: black.withOpacity(0.05)),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    color: cardColor,
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildCardTitle('Price Breakdown'),
                          _buildPriceRow(
                            priceDetails['title'],
                            priceDetails['price'],
                          ),
                          for (var fee in priceDetails['fees'].entries)
                            _buildPriceRow(fee.key, fee.value),
                          Divider(height: 30, color: black.withOpacity(0.1)),
                          _buildPriceRow('Total', totalPrice, isTotal: true),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    color: cardColor,
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildCardTitle('Payment Information'),
                          _buildOptionSelector(),
                          _buildPaymentField(
                            label: 'Cardholder Name',
                            value: 'Austin Martin',
                          ),
                          _buildPaymentField(
                            label: 'Card Number',
                            value: '•••• •••• •••• 4242',
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _buildPaymentField(
                                  label: 'Expiry Date',
                                  value: '12/26',
                                ),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: _buildPaymentField(
                                  label: 'CVC',
                                  value: '•••',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Price',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  Text(
                    '\$${totalPrice.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    print(
                      "Initiating ${_selectedOption} transaction for \$${totalPrice.toStringAsFixed(2)}...",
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
                    priceDetails['buttonText'],
                    style: const TextStyle(
                      fontSize: 18,
                      color: white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// // --- SHARED CONSTANTS ---
// const Color primaryBlue = Color(0xFF1E88E5); // Example Blue
// const Color screenBackgroundColor = Color(0xFFF5F5F5); // Light Grey

// // --- SHARED COMPONENTS (CustomStatusBar) ---
// // NOTE: CustomStatusBar and helper functions (_buildCardTitle, _buildPriceRow)
// // are assumed to be defined once and reused, but they are included here for completeness.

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
//               const Text(
//                 '9:41',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 15,
//                   height: 1.0,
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
//               const Row(
//                 children: [
//                   Icon(
//                     Icons.signal_cellular_4_bar,
//                     color: Colors.white,
//                     size: 18,
//                   ),
//                   SizedBox(width: 4),
//                   Icon(Icons.battery_full, color: Colors.white, size: 18),
//                 ],
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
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

// // Helper for Price/Fee rows
// Widget _buildPriceRow(String label, String amount, {bool isTotal = false}) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 8.0),
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: isTotal ? 18 : 16,
//             fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//             color: isTotal ? Colors.black : Colors.black87,
//           ),
//         ),
//         Text(
//           amount,
//           style: TextStyle(
//             fontSize: isTotal ? 18 : 16,
//             fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
//             color: isTotal ? primaryBlue : Colors.black54,
//           ),
//         ),
//       ],
//     ),
//   );
// }

// // Helper for input fields (used for both Buyer and Payment Info)
// Widget _buildInputField({required String label, required String value}) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Padding(
//         padding: const EdgeInsets.only(top: 8.0, left: 5),
//         child: Text(
//           label,
//           style: const TextStyle(
//             color: Colors.black,
//             fontSize: 14,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       Card(
//         color: Colors.white,
//         margin: const EdgeInsets.only(top: 8, bottom: 15),
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//           side: BorderSide(color: Colors.black.withOpacity(0.1), width: 1),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
//           child: Text(
//             value,
//             style: const TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.normal,
//               color: Colors.black,
//             ),
//           ),
//         ),
//       ),
//     ],
//   );
// }

// // Helper to build a section title inside a Card
// Widget _buildCardTitle(String title) {
//   return Padding(
//     padding: const EdgeInsets.only(bottom: 15.0),
//     child: Text(
//       title,
//       style: const TextStyle(
//         fontSize: 18,
//         fontWeight: FontWeight.bold,
//         color: Colors.black,
//       ),
//     ),
//   );
// }

// // --- CHECKOUT DETAILS SCREEN IMPLEMENTATION ---
// class CheckoutDetailsScreen extends StatelessWidget {
//   const CheckoutDetailsScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: 'Checkout Details',
//             onBack: () => Navigator.maybePop(context),
//           ),

//           Container(height: 1, color: Colors.black.withOpacity(0.05)),

//           // SCROLLABLE CONTENT (CARDS)
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // --- Card 1: Price Breakdown Card ---
//                   Card(
//                     color: Colors.white,
//                     margin: EdgeInsets.zero,
//                     elevation: 1,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildCardTitle('Price Breakdown'),
//                           // Car Summary Row (Placeholder)
//                           Row(
//                             children: [
//                               Container(
//                                 width: 60,
//                                 height: 40,
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey.shade200,
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: const Center(
//                                   child: Text(
//                                     "Car",
//                                     style: TextStyle(
//                                       color: Colors.black54,
//                                       fontSize: 10,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 15),
//                               const Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       'Jeep Recon',
//                                       style: TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     Text(
//                                       'For Sale',
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         color: Colors.black54,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               TextButton(
//                                 onPressed: () {},
//                                 child: Text(
//                                   'Change',
//                                   style: TextStyle(
//                                     color: primaryBlue,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const Divider(height: 30, thickness: 1),
//                           _buildPriceRow('Car Rental (3 days)', '\$300'),
//                           _buildPriceRow('Shipping Fee', '\$50'),
//                           _buildPriceRow('Taxes & Fees', '\$25'),
//                           const Divider(height: 30, thickness: 1),
//                           _buildPriceRow('Total', '\$375', isTotal: true),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   // --- Card 2: Buyer Information Card (The Feature You Requested) ---
//                   Card(
//                     color: Colors.white,
//                     margin: EdgeInsets.zero,
//                     elevation: 1,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 20.0,
//                         vertical: 20.0,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildCardTitle('Buyer Information'),
//                           _buildInputField(
//                             label: 'Full Name',
//                             value: 'Bilal Ahmed',
//                           ),
//                           _buildInputField(
//                             label: 'Phone Number',
//                             value: '+92 300 1234567',
//                           ),
//                           _buildInputField(
//                             label: 'Delivery Address',
//                             value: 'Street 10, DHA Phase 5, Lahore, PK',
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   // --- Card 3: Payment Information Card ---
//                   Card(
//                     color: Colors.white,
//                     margin: EdgeInsets.zero,
//                     elevation: 1,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 20.0,
//                         vertical: 20.0,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildCardTitle('Payment Information'),
//                           _buildInputField(
//                             label: 'Cardholder Name',
//                             value: 'Austin Martin',
//                           ),
//                           _buildInputField(
//                             label: 'Card Number',
//                             value: '•••• •••• •••• 4242',
//                           ),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: _buildInputField(
//                                   label: 'Expiry Date',
//                                   value: '12/26',
//                                 ),
//                               ),
//                               const SizedBox(width: 20),
//                               Expanded(
//                                 child: _buildInputField(
//                                   label: 'CVC',
//                                   value: '•••',
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),

//       // --- FIXED FOOTER (Total Price & Reserve Button) ---
//       bottomNavigationBar: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 10,
//               offset: Offset(0, -2),
//             ),
//           ],
//         ),
//         child: SafeArea(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Total Price',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   Text(
//                     '\$375',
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
//                     if (context.mounted) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text('Finalizing reservation...'),
//                         ),
//                       );
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: primaryBlue,
//                     padding: const EdgeInsets.symmetric(vertical: 18),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   child: const Text(
//                     'Reserve Now',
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
