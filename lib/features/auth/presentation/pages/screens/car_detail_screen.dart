// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'time_location_screen.dart'; 
// import 'cart_screen.dart'; 
// Widget _buildFeatureIcon(IconData icon, String label) {
//   return Column(
//     mainAxisSize: MainAxisSize.min, // Take minimum space
//     children: [
//       Icon(icon, color: Colors.blue.shade700, size: 30),
//       const SizedBox(height: 5),
//       Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
//     ],
//   );
// }
// Widget _buildSectionTitle(String title) {
//   return Align(
//     alignment: Alignment.topLeft,
//     child: Padding(
//       padding: const EdgeInsets.only(left: 20.0, bottom: 6.0, top: 12.0),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 17,
//           fontWeight: FontWeight.bold,
//           color: Colors.black87,
//         ),
//       ),
//     ),
//   );
// }
// Widget _buildDetailCard(
//   BuildContext context,
//   IconData icon,
//   String text, {
//   required Color iconBgColor,
//   required Color iconColor,
//   VoidCallback? onTap,
// }) {
//   final double screenWidth = MediaQuery.of(context).size.width;
//   return Container(
//     margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
//     child: Card(
//       color: Colors.white,
//       elevation: 3,
//       clipBehavior: Clip.antiAlias,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       child: InkWell(
//         onTap: onTap,
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 12.0),
//           child: Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: iconBgColor,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(icon, color: iconColor, size: 22),
//               ),
//               const SizedBox(width: 15),
//               Expanded(
//                 child: Text(
//                   text,
//                   style: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//               Container(
//                 decoration: BoxDecoration(
//                   color: Colors.blue.shade700,
//                   shape: BoxShape.circle,
//                 ),
//                 padding: const EdgeInsets.all(6),
//                 child: const Icon(
//                   Icons.arrow_forward_ios,
//                   color: Colors.white,
//                   size: 14,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }

// class CarDetailScreen extends StatelessWidget {
//   const CarDetailScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final double screenHeight = MediaQuery.of(context).size.height;
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double appBarHeight = kToolbarHeight;
//     final double topSafeAreaPadding = MediaQuery.of(context).padding.top;
//     const double footerButtonHeight = 50.0;
//     const double footerVerticalPadding = 15.0;
//     final double svgOverlapHeight = screenHeight * 0.42;
//     final double carImageHeight = screenHeight * 0.12;
//     const double carCardInternalVPadding = 20.0;
//     const double carTextHeight = 70.0;
//     const double featuresRowHeight = 50.0;
//     const double spacingInsideCard = 32.0;
//     final double carCardTotalHeight =
//         carImageHeight +
//         carTextHeight +
//         featuresRowHeight +
//         carCardInternalVPadding +
//         spacingInsideCard;

//     final double carCardTopPosition =
//         topSafeAreaPadding + appBarHeight + (screenHeight * 0.04);
//     final double scrollContentTopPosition =
//         carCardTopPosition + carCardTotalHeight + 15.0;

//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       body: Stack(
//         children: [
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             height: svgOverlapHeight,
//             child: SvgPicture.asset(
//               'assets/svg/background.svg',
//               fit: BoxFit.fill,
//               placeholderBuilder: (context) =>
//                   Container(color: Colors.blue.shade700),
//             ),
//           ),
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             height: appBarHeight + topSafeAreaPadding,
//             child: AppBar(
//               backgroundColor: Colors.transparent,
//               elevation: 0,
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
//                 onPressed: () => Navigator.of(context).pop(),
//               ),
//               title: const Text(''),
//             ),
//           ),
//           Positioned(
//             top: carCardTopPosition,
//             left: screenWidth * 0.08,
//             right: screenWidth * 0.08,
//             child: Card(
//               color: Colors.white,
//               elevation: 5,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 10.0,
//                   horizontal: 20.0,
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Image.asset(
//                       'assets/images/orange_audi.png',
//                       height: carImageHeight,
//                       fit: BoxFit.contain,
//                       errorBuilder: (context, error, stackTrace) {
//                         return Container(
//                           height: carImageHeight,
//                           color: Colors.grey[200],
//                           child: const Center(
//                             child: Text(
//                               'Orange Audi Image',
//                               style: TextStyle(color: Colors.red),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                     const SizedBox(height: 8),
//                     const Text(
//                       'Orange Audi',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       '4 doors | Audi A4 Sports',
//                       style: TextStyle(fontSize: 13, color: Colors.grey[600]),
//                     ),
//                     const SizedBox(height: 8),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         ...List.generate(
//                           5,
//                           (index) => Icon(
//                             Icons.star,
//                             color: Colors.amber,
//                             size: screenWidth * 0.04,
//                           ),
//                         ),
//                         const SizedBox(width: 5),
//                         Text(
//                           '(23.5k)',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey[600],
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 12),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         _buildFeatureIcon(Icons.drive_eta, 'Automatic'),
//                         _buildFeatureIcon(Icons.ac_unit, 'Air Con'),
//                         _buildFeatureIcon(Icons.person, '5 Seater'),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             top: scrollContentTopPosition,
//             left: 0,
//             right: 0,
//             bottom: footerButtonHeight + footerVerticalPadding * 2,
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.only(bottom: 20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildSectionTitle('Trip Dates'),
//                   _buildDetailCard(
//                     context,
//                     Icons.calendar_today,
//                     '03-07-2020 - 05-07-2020',
//                     iconBgColor: Colors.pink.shade100,
//                     iconColor: Colors.pink.shade700,
//                   ),
//                   const SizedBox(height: 15),
//                   _buildSectionTitle('Pickup & Return'),
//                   _buildDetailCard(
//                     context,
//                     Icons.location_on,
//                     'Miami, 786 FL',
//                     iconBgColor: const Color(0xFFE1BEE7),
//                     iconColor: const Color(0xFF6A1B9A),
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => const LocationTimeScreen(),
//                         ),
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 30),
//                 ],
//               ),
//             ),
//           ),
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: SafeArea(
//               top: false,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 20,
//                   vertical: 15,
//                 ),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: const BorderRadius.vertical(
//                     top: Radius.circular(30),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.2),
//                       spreadRadius: 5,
//                       blurRadius: 7,
//                       offset: const Offset(0, -3),
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         const Text(
//                           'Total',
//                           style: TextStyle(fontSize: 14, color: Colors.grey),
//                         ),
//                         Text(
//                           '\$399 / trip',
//                           style: TextStyle(
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.blue.shade700,
//                           ),
//                         ),
//                       ],
//                     ),
//                     ElevatedButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 const CartScreen(), 
//                           ),
//                         );
//                       }, 
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.red,
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 30,
//                           vertical: 14,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                       ),
//                       child: const Text(
//                         'Go to Checkout',
//                         style: TextStyle(
//                           fontSize: 16,
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'time_location_screen.dart';
import 'cart_screen.dart';
import '/features/auth/presentation/theme/color.dart'; // ✅ Import your shared color file

Widget _buildFeatureIcon(IconData icon, String label) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, color: burgundy, size: 30),
      const SizedBox(height: 5),
      Text(label, style: TextStyle(fontSize: 12, color: grey)),
    ],
  );
}

Widget _buildSectionTitle(String title) {
  return Align(
    alignment: Alignment.topLeft,
    child: Padding(
      padding: const EdgeInsets.only(left: 20.0, bottom: 6.0, top: 12.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
          color: black,
        ),
      ),
    ),
  );
}

Widget _buildDetailCard(
  BuildContext context,
  IconData icon,
  String text, {
  required Color iconBgColor,
  required Color iconColor,
  VoidCallback? onTap,
}) {
  final double screenWidth = MediaQuery.of(context).size.width;
  return Container(
    margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
    child: Card(
      color: cardColor,
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 12.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: burgundy,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(6),
                child: const Icon(
                  Icons.arrow_forward_ios,
                  color: white,
                  size: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class CarDetailScreen extends StatelessWidget {
  const CarDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double appBarHeight = kToolbarHeight;
    final double topSafeAreaPadding = MediaQuery.of(context).padding.top;

    const double footerButtonHeight = 50.0;
    const double footerVerticalPadding = 15.0;

    final double svgOverlapHeight = screenHeight * 0.42;
    final double carImageHeight = screenHeight * 0.12;
    const double carCardInternalVPadding = 20.0;
    const double carTextHeight = 70.0;
    const double featuresRowHeight = 50.0;
    const double spacingInsideCard = 32.0;

    final double carCardTotalHeight =
        carImageHeight +
        carTextHeight +
        featuresRowHeight +
        carCardInternalVPadding +
        spacingInsideCard;

    final double carCardTopPosition =
        topSafeAreaPadding + appBarHeight + (screenHeight * 0.04);
    final double scrollContentTopPosition =
        carCardTopPosition + carCardTotalHeight + 15.0;

    return Scaffold(
      backgroundColor: cream, // ✅ use app background
      body: Stack(
        children: [
          // Top SVG background
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: svgOverlapHeight,
            child: SvgPicture.asset(
              'assets/svg/background.svg',
              fit: BoxFit.fill,
              placeholderBuilder: (context) => Container(color: burgundy),
            ),
          ),

          // Transparent AppBar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: appBarHeight + topSafeAreaPadding,
            child: AppBar(
              backgroundColor: transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: white),
                onPressed: () => Navigator.of(context).pop(),
              ),
              title: const Text(''),
            ),
          ),

          // Car card
          Positioned(
            top: carCardTopPosition,
            left: screenWidth * 0.08,
            right: screenWidth * 0.08,
            child: Card(
              color: cardColor,
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/orange_audi.png',
                      height: carImageHeight,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: carImageHeight,
                          color: silver,
                          child: const Center(
                            child: Text(
                              'Orange Audi Image',
                              style: TextStyle(color: errorRed),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Orange Audi',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '4 doors | Audi A4 Sports',
                      style: TextStyle(fontSize: 13, color: grey),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ...List.generate(
                          5,
                          (index) => const Icon(
                            Icons.star,
                            color: accentGold,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '(23.5k)',
                          style: TextStyle(fontSize: 12, color: grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildFeatureIcon(Icons.drive_eta, 'Automatic'),
                        _buildFeatureIcon(Icons.ac_unit, 'Air Con'),
                        _buildFeatureIcon(Icons.person, '5 Seater'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Scrollable content
          Positioned(
            top: scrollContentTopPosition,
            left: 0,
            right: 0,
            bottom: footerButtonHeight + footerVerticalPadding * 2,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Trip Dates'),
                  _buildDetailCard(
                    context,
                    Icons.calendar_today,
                    '03-07-2020 - 05-07-2020',
                    iconBgColor: creamDark,
                    iconColor: burgundy,
                  ),
                  const SizedBox(height: 15),
                  _buildSectionTitle('Pickup & Return'),
                  _buildDetailCard(
                    context,
                    Icons.location_on,
                    'Miami, 786 FL',
                    iconBgColor: creamLight,
                    iconColor: burgundyLight,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LocationTimeScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),

          // Bottom bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.2),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, -3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(fontSize: 14, color: grey),
                        ),
                        Text(
                          '\$399 / trip',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: burgundy,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CartScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: burgundy,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        'Go to Checkout',
                        style: TextStyle(
                          fontSize: 16,
                          color: white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
