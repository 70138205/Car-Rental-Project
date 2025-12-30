
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// const Color primaryBlue = Color(0xFF1565C0);
// const Color backgroundColor = Color(0xFFF9F9F9);
// const Color cardColor = Colors.white;
// const Color borderColor = Color(0xFFE0E0E0);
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
// class ShippingAddressScreen extends StatefulWidget {
//   const ShippingAddressScreen({Key? key}) : super(key: key);

//   @override
//   State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
// }

// class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
//   int selectedAddressIndex = 0;

//   final List<Map<String, String>> addresses = [
//     {"title": "Home", "address": "1901 Thornridge Cir. Shiloh, Hawaii 81063"},
//     {
//       "title": "Office",
//       "address": "4517 Washington Ave. Manchester, Kentucky 39495",
//     },
//     {
//       "title": "Parent’s House",
//       "address": "8502 Preston Rd. Inglewood, Maine 98380",
//     },
//     {
//       "title": "Friend’s House",
//       "address": "2464 Royal Ln. Mesa, New Jersey 45463",
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: backgroundColor,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: "Shipping Address",
//             onBack: () => Navigator.pop(context),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               child: Column(
//                 children: [
//                   Expanded(
//                     child: ListView.separated(
//                       itemCount: addresses.length,
//                       separatorBuilder: (context, index) =>
//                           const SizedBox(height: 12),
//                       itemBuilder: (context, index) {
//                         final address = addresses[index];
//                         return GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               selectedAddressIndex = index;
//                             });
//                           },
//                           child: Container(
//                             decoration: BoxDecoration(
//                               color: cardColor,
//                               borderRadius: BorderRadius.circular(12),
//                               border: Border.all(
//                                 color: selectedAddressIndex == index
//                                     ? primaryBlue
//                                     : borderColor,
//                                 width: selectedAddressIndex == index ? 1.5 : 1,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withOpacity(0.03),
//                                   blurRadius: 6,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             padding: const EdgeInsets.symmetric(
//                               vertical: 14,
//                               horizontal: 12,
//                             ),
//                             child: Row(
//                               children: [
//                                 const Icon(
//                                   Icons.location_on_outlined,
//                                   color: primaryBlue,
//                                   size: 26,
//                                 ),
//                                 const SizedBox(width: 10),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         address["title"]!,
//                                         style: const TextStyle(
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: 16,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 4),
//                                       Text(
//                                         address["address"]!,
//                                         style: const TextStyle(
//                                           fontSize: 13,
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Radio<int>(
//                                   value: index,
//                                   groupValue: selectedAddressIndex,
//                                   activeColor: primaryBlue,
//                                   onChanged: (value) {
//                                     setState(() {
//                                       selectedAddressIndex = value!;
//                                     });
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   GestureDetector(
//                     onTap: () {
//                     },
//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(
//                         vertical: 16,
//                         horizontal: 12,
//                       ),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(
//                           color: borderColor,
//                           style: BorderStyle.solid,
//                         ),
//                         color: Colors.transparent,
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: const [
//                           Icon(Icons.add, color: Colors.black54),
//                           SizedBox(width: 6),
//                           Text(
//                             "Add New Shipping Address",
//                             style: TextStyle(
//                               color: Colors.black87,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/features/auth/presentation/theme/color.dart'; // import your centralized colors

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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
              Container(
                width: 100,
                height: 25,
                decoration: BoxDecoration(
                  color: black,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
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

class ShippingAddressScreen extends StatefulWidget {
  const ShippingAddressScreen({Key? key}) : super(key: key);

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  int selectedAddressIndex = 0;

  final List<Map<String, String>> addresses = [
    {"title": "Home", "address": "1901 Thornridge Cir. Shiloh, Hawaii 81063"},
    {
      "title": "Office",
      "address": "4517 Washington Ave. Manchester, Kentucky 39495",
    },
    {
      "title": "Parent’s House",
      "address": "8502 Preston Rd. Inglewood, Maine 98380",
    },
    {
      "title": "Friend’s House",
      "address": "2464 Royal Ln. Mesa, New Jersey 45463",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: [
          CustomStatusBar(
            title: "Shipping Address",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemCount: addresses.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final address = addresses[index];
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedAddressIndex = index;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: cardColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: selectedAddressIndex == index
                                    ? primaryColor
                                    : borderColor,
                                width: selectedAddressIndex == index ? 1.5 : 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: black.withOpacity(0.03),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 12,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  color: burgundy,
                                  size: 26,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        address["title"]!,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                          color: black,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        address["address"]!,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Radio<int>(
                                  value: index,
                                  groupValue: selectedAddressIndex,
                                  activeColor: primaryColor,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedAddressIndex = value!;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: borderColor,
                          style: BorderStyle.solid,
                        ),
                        color: transparent,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.add, color: grey),
                          SizedBox(width: 6),
                          Text(
                            "Add New Shipping Address",
                            style: TextStyle(
                              color: black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
