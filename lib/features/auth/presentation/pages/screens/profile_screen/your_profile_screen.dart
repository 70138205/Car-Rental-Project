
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
//         ],
//       ),
//     );
//   }
// }



// class YourProfileScreen extends StatelessWidget {
//   const YourProfileScreen({Key? key}) : super(key: key);

//   static const String _profilePicPath = 'assets/images/john.jpg';

//   Widget _buildProfileOptionTile(
//     IconData icon,
//     String title, {
//     VoidCallback? onTap,
//   }) {
//     return Column(
//       children: [
//         ListTile(
//           leading: Icon(icon, color: Colors.black87, size: 28),
//           title: Text(
//             title,
//             style: const TextStyle(fontSize: 16, color: Colors.black87),
//           ),
//           trailing: const Icon(
//             Icons.arrow_forward_ios,
//             size: 18,
//             color: Colors.grey,
//           ),
//           onTap: onTap,
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final double screenHeight = MediaQuery.of(context).size.height;
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double statusBarHeight = MediaQuery.of(context).padding.top;

//     SystemChrome.setSystemUIOverlayStyle(
//       const SystemUiOverlayStyle(
//         statusBarIconBrightness: Brightness.light,
//         statusBarBrightness: Brightness.dark,
//         statusBarColor: Colors.transparent,
//       ),
//     );

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: Stack(
//         children: [

//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             height: screenHeight * 0.35,
//             child: Container(
//               decoration: const BoxDecoration(
//                 color: primaryBlue, 
//                 borderRadius: BorderRadius.vertical(
//                   bottom: Radius.circular(30),
//                 ),
//               ),
//               child: Stack(
//                 children: [

//                   const CustomStatusBar(title: "Profile"),
//                   Positioned(
//                     top: statusBarHeight + 50,
//                     left: 10,
//                     child: IconButton(
//                       icon: const Icon(
//                         Icons.arrow_back,
//                         color: Colors.white,
//                         size: 28,
//                       ),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                   ),
//                   Positioned(
//                     top: statusBarHeight + 50,
//                     right: 10,
//                     child: IconButton(
//                       icon: const Icon(
//                         Icons.settings,
//                         color: Colors.white,
//                         size: 28,
//                       ),
//                       onPressed: () {},
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Positioned(
//             top: screenHeight * 0.2,
//             left: 20,
//             right: 20,
//             child: Card(
//               elevation: 5,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 20.0,
//                   vertical: 0,
//                 ),
//                 child: Column(
//                   children: [
//                     SizedBox(height: screenWidth * 0.15),
//                     Text(
//                       'Lloyd Haynes',
//                       style: TextStyle(
//                         fontSize: screenWidth * 0.055,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     Text(
//                       'callie_parisian@rosenbaum.ca',
//                       style: TextStyle(
//                         fontSize: screenWidth * 0.035,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     _buildProfileOptionTile(Icons.folder_open, 'My projects'),
//                     _buildProfileOptionTile(Icons.person_outline, 'Account'),
//                     _buildProfileOptionTile(Icons.share, 'Share with friends'),
//                     _buildProfileOptionTile(Icons.star_border, 'Review'),
//                     _buildProfileOptionTile(Icons.info_outline, 'Info'),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             top: screenHeight * 0.2 - screenWidth * 0.15,
//             left: screenWidth * 0.5 - screenWidth * 0.15,
//             child: CircleAvatar(
//               radius: screenWidth * 0.15,
//               backgroundColor: Colors.white,
//               child: Padding(
//                 padding: const EdgeInsets.all(3.0),
//                 child: CircleAvatar(
//                   radius: screenWidth * 0.15 - 3,
//                   backgroundImage: const AssetImage(_profilePicPath),
//                   backgroundColor: Colors.grey.shade200,
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             bottom: screenHeight * 0.04,
//             left: 20,
//             right: 20,
//             child: Row(
//               children: [
//                 Container(
//                   width: screenWidth * 0.15,
//                   height: screenHeight * 0.07,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(15),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.2),
//                         spreadRadius: 2,
//                         blurRadius: 5,
//                         offset: const Offset(0, 3),
//                       ),
//                     ],
//                   ),
//                   child: IconButton(
//                     icon: const Icon(Icons.arrow_back, color: Colors.black87),
//                     onPressed: () => Navigator.pop(context),
//                   ),
//                 ),
//                 const SizedBox(width: 15),
//                 Expanded(
//                   child: SizedBox(
//                     height: screenHeight * 0.07,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         print('Save button pressed');
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blue.shade700,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         elevation: 5,
//                       ),
//                       child: const Text(
//                         'SAVE',
//                         style: TextStyle(
//                           fontSize: 18,
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/features/auth/presentation/theme/color.dart'; // ← import your color.dart file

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
      color: burgundy,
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
        ],
      ),
    );
  }
}

class YourProfileScreen extends StatelessWidget {
  const YourProfileScreen({Key? key}) : super(key: key);

  static const String _profilePicPath = 'assets/images/john.jpg';

  Widget _buildProfileOptionTile(
    IconData icon,
    String title, {
    VoidCallback? onTap,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: textColor, size: 28),
          title: Text(
            title,
            style: const TextStyle(fontSize: 16, color: black),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 18, color: grey),
          onTap: onTap,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        statusBarColor: Colors.transparent,
      ),
    );

    return Scaffold(
      backgroundColor: cream,
      body: Stack(
        children: [
          // --- Header background ---
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: screenHeight * 0.35,
            child: Container(
              decoration: const BoxDecoration(
                color: burgundy,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
              ),
              child: Stack(
                children: [
                  const CustomStatusBar(title: "Profile"),
                  Positioned(
                    top: statusBarHeight + 50,
                    left: 10,
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: white,
                        size: 28,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Positioned(
                    top: statusBarHeight + 50,
                    right: 10,
                    child: IconButton(
                      icon: const Icon(Icons.settings, color: white, size: 28),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
          ),

          // --- Profile Card ---
          Positioned(
            top: screenHeight * 0.2,
            left: 20,
            right: 20,
            child: Card(
              color: white,
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 0,
                ),
                child: Column(
                  children: [
                    SizedBox(height: screenWidth * 0.15),
                    Text(
                      'Lloyd Haynes',
                      style: TextStyle(
                        fontSize: screenWidth * 0.055,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'callie_parisian@rosenbaum.ca',
                      style: TextStyle(
                        fontSize: screenWidth * 0.035,
                        color: grey,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildProfileOptionTile(Icons.folder_open, 'My projects'),
                    _buildProfileOptionTile(Icons.person_outline, 'Account'),
                    _buildProfileOptionTile(Icons.share, 'Share with friends'),
                    _buildProfileOptionTile(Icons.star_border, 'Review'),
                    _buildProfileOptionTile(Icons.info_outline, 'Info'),
                  ],
                ),
              ),
            ),
          ),

          // --- Profile Picture ---
          Positioned(
            top: screenHeight * 0.2 - screenWidth * 0.15,
            left: screenWidth * 0.5 - screenWidth * 0.15,
            child: CircleAvatar(
              radius: screenWidth * 0.15,
              backgroundColor: white,
              child: Padding(
                padding: const EdgeInsets.all(3.0),
                child: CircleAvatar(
                  radius: screenWidth * 0.15 - 3,
                  backgroundImage: const AssetImage(_profilePicPath),
                  backgroundColor: silver,
                ),
              ),
            ),
          ),

          // --- Bottom Buttons ---
          Positioned(
            bottom: screenHeight * 0.04,
            left: 20,
            right: 20,
            child: Row(
              children: [
                Container(
                  width: screenWidth * 0.15,
                  height: screenHeight * 0.07,
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: black),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: SizedBox(
                    height: screenHeight * 0.07,
                    child: ElevatedButton(
                      onPressed: () {
                        print('Save button pressed');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: burgundy,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                      ),
                      child: const Text(
                        'SAVE',
                        style: TextStyle(
                          fontSize: 18,
                          color: white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
