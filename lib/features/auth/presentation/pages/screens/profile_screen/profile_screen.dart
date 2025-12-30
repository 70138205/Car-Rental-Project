

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/your_profile_screen.dart';
// import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/my_orders_screen.dart';
// import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/help_center_screen.dart';
// import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/settings_screen.dart';
// import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/edit_profile_screen.dart'; // <-- Yeh file import honi chahiye


// class ProfileOptionTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final VoidCallback? onTap;

//   const ProfileOptionTile({
//     Key? key,
//     required this.icon,
//     required this.title,
//     this.onTap,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0),
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         leading: Icon(icon, color: Colors.blue.shade700, size: 28),
//         title: Text(
//           title,
//           style: const TextStyle(
//             fontSize: 16,
//             color: Colors.black87,
//             fontWeight: FontWeight.normal,
//           ),
//         ),
//         trailing: const Icon(
//           Icons.arrow_forward_ios,
//           size: 18,
//           color: Colors.grey,
//         ),
//         onTap: onTap,
//       ),
//     );
//   }
// }

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({Key? key}) : super(key: key);

//   static const String _profileSvgPath = 'assets/svg/profile.svg';
//   static const String _profileImagePath = 'assets/images/john.jpg';

//   @override
//   Widget build(BuildContext context) {
//     final double screenHeight = MediaQuery.of(context).size.height;
//     final double screenWidth = MediaQuery.of(context).size.width;

//     final double svgHeaderHeight = screenHeight * 0.40;
//     final double profilePicRadius = screenWidth * 0.20;
//     final double profilePicCenterYInSvg = svgHeaderHeight * 0.65;
//     final double profilePicTopPosition =
//         profilePicCenterYInSvg - profilePicRadius;
//     final double contentTopPosition =
//         profilePicTopPosition + (profilePicRadius * 2) + (screenHeight * 0.02);

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             height: svgHeaderHeight,
//             child: SvgPicture.asset(
//               _profileSvgPath,
//               fit: BoxFit.fill,
//               alignment: Alignment.topCenter,
//               placeholderBuilder: (BuildContext context) =>
//                   Container(color: Colors.blue.shade700),
//             ),
//           ),
//           Positioned(
//             top: profilePicTopPosition,
//             left: screenWidth * 0.5 - profilePicRadius,
//             child: Stack(
//               alignment: Alignment.bottomRight,
//               children: [
//                 CircleAvatar(
//                   radius: profilePicRadius,
//                   backgroundColor: Colors.white,
//                   child: Padding(
//                     padding: const EdgeInsets.all(4.0),
//                     child: CircleAvatar(
//                       radius: profilePicRadius - 4,
//                       backgroundColor: Colors.grey.shade200,
//                       child: ClipOval(
//                         child: Image.asset(
//                           _profileImagePath,
//                           fit: BoxFit.cover,
//                           width: profilePicRadius * 2,
//                           height: profilePicRadius * 2,
//                           errorBuilder: (context, error, stackTrace) {
//                             return const Icon(
//                               Icons.person,
//                               size: 100,
//                               color: Colors.grey,
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   bottom: 0,
//                   right: 0,
//                   child: GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) =>
//                               const EditProfileScreen(), 
//                         ),
//                       );
//                     },
//                     child: CircleAvatar(
//                       radius: screenWidth * 0.045,
//                       backgroundColor: Colors.white,
//                       child: Icon(
//                         Icons.edit,
//                         color: Colors.blue.shade700,
//                         size: screenWidth * 0.04,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Positioned(
//             top: contentTopPosition,
//             left: 0,
//             right: 0,
//             bottom: 0,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const Text(
//                   'John Wick',
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   'john.wick@example.com',
//                   style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
//                 ),
//                 SizedBox(height: screenHeight * 0.04),

//                 Expanded(
//                   child: SingleChildScrollView(
//                     padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                     child: Column(
//                       children: [
//                         ProfileOptionTile(
//                           icon: Icons.person_outline,
//                           title: 'Your profile',
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const YourProfileScreen(),
//                               ),
//                             );
//                           },
//                         ),
//                         const ProfileOptionTile(
//                           icon: Icons.location_on_outlined,
//                           title: 'Manage Address',
//                           onTap: null,
//                         ),
//                         const ProfileOptionTile(
//                           icon: Icons.credit_card_outlined,
//                           title: 'Payment Methods',
//                           onTap: null,
//                         ),
//                         ProfileOptionTile(
//                           icon: Icons.receipt_long_outlined,
//                           title: 'My Orders',
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const MyOrdersScreen(),
//                               ),
//                             );
//                           },
//                         ),
//                         const ProfileOptionTile(
//                           icon: Icons.local_offer_outlined,
//                           title: 'My Coupons',
//                           onTap: null,
//                         ),
//                         const ProfileOptionTile(
//                           icon: Icons.account_balance_wallet_outlined,
//                           title: 'My Wallet',
//                           onTap: null,
//                         ),
//                         ProfileOptionTile(
//                           icon: Icons.settings_outlined,
//                           title: 'Settings',
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const SettingsScreen(),
//                               ),
//                             );
//                           },
//                         ),
//                         ProfileOptionTile(
//                           icon: Icons.help_outline,
//                           title: 'Help Center',
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => const HelpCenterScreen(),
//                               ),
//                             );
//                           },
//                         ),
//                         SizedBox(height: screenHeight * 0.1),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Positioned(
//           //   bottom: 0,
//           //   left: 0,
//           //   right: 0,
//           //   child: Container(
//           //     height: screenHeight * 0.08,
//           //     decoration: BoxDecoration(
//           //       color: Colors.white,
//           //       boxShadow: [
//           //         BoxShadow(
//           //           color: Colors.grey.withOpacity(0.3),
//           //           spreadRadius: 2,
//           //           blurRadius: 5,
//           //           offset: const Offset(0, -3),
//           //         ),
//           //       ],
//           //     ),
//           //     child: const Row(
//           //       mainAxisAlignment: MainAxisAlignment.spaceAround,
//           //       children: [
//           //         Icon(Icons.home_outlined, color: Colors.grey, size: 30),
//           //         Icon(Icons.favorite_border, color: Colors.grey, size: 30),
//           //         Icon(Icons.chat_bubble_outline, color: Colors.grey, size: 30),
//           //         Icon(Icons.person, color: Colors.blue, size: 30),
//           //       ],
//           //     ),
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }
// }
import '/features/auth/presentation/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/your_profile_screen.dart';
import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/my_orders_screen.dart';
import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/help_center_screen.dart';
import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/settings_screen.dart';
import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/edit_profile_screen.dart';

class ProfileOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const ProfileOptionTile({
    Key? key,
    required this.icon,
    required this.title,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: burgundy, size: 28), // ✅ replaced
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            color: black, // ✅ replaced
            fontWeight: FontWeight.normal,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
          color: grey, // ✅ replaced
        ),
        onTap: onTap,
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  static const String _profileSvgPath = 'assets/svg/profile.svg';
  static const String _profileImagePath = 'assets/images/john.jpg';

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    final double svgHeaderHeight = screenHeight * 0.40;
    final double profilePicRadius = screenWidth * 0.20;
    final double profilePicCenterYInSvg = svgHeaderHeight * 0.65;
    final double profilePicTopPosition =
        profilePicCenterYInSvg - profilePicRadius;
    final double contentTopPosition =
        profilePicTopPosition + (profilePicRadius * 2) + (screenHeight * 0.02);

    return Scaffold(
      backgroundColor: cream, // ✅ replaced
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: svgHeaderHeight,
            child: SvgPicture.asset(
              _profileSvgPath,
              fit: BoxFit.fill,
              alignment: Alignment.topCenter,
              placeholderBuilder: (BuildContext context) =>
                  Container(color: burgundy), // ✅ replaced
            ),
          ),
          Positioned(
            top: profilePicTopPosition,
            left: screenWidth * 0.5 - profilePicRadius,
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: profilePicRadius,
                  backgroundColor: white, // ✅ replaced
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: CircleAvatar(
                      radius: profilePicRadius - 4,
                      backgroundColor: grey.withOpacity(0.2), // ✅ replaced
                      child: ClipOval(
                        child: Image.asset(
                          _profileImagePath,
                          fit: BoxFit.cover,
                          width: profilePicRadius * 2,
                          height: profilePicRadius * 2,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.person,
                              size: 100,
                              color: grey, // ✅ replaced
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditProfileScreen(),
                        ),
                      );
                    },
                    child: CircleAvatar(
                      radius: screenWidth * 0.045,
                      backgroundColor: white, // ✅ replaced
                      child: Icon(
                        Icons.edit,
                        color: burgundy, // ✅ replaced
                        size: screenWidth * 0.04,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: contentTopPosition,
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'John Wick',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: black, // ✅ replaced
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'john.wick@example.com',
                  style: TextStyle(fontSize: 14, color: grey), // ✅ replaced
                ),
                SizedBox(height: screenHeight * 0.04),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: [
                        ProfileOptionTile(
                          icon: Icons.person_outline,
                          title: 'Your profile',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const YourProfileScreen(),
                              ),
                            );
                          },
                        ),
                        const ProfileOptionTile(
                          icon: Icons.location_on_outlined,
                          title: 'Manage Address',
                          onTap: null,
                        ),
                        const ProfileOptionTile(
                          icon: Icons.credit_card_outlined,
                          title: 'Payment Methods',
                          onTap: null,
                        ),
                        ProfileOptionTile(
                          icon: Icons.receipt_long_outlined,
                          title: 'My Orders',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MyOrdersScreen(),
                              ),
                            );
                          },
                        ),
                        const ProfileOptionTile(
                          icon: Icons.local_offer_outlined,
                          title: 'My Coupons',
                          onTap: null,
                        ),
                        const ProfileOptionTile(
                          icon: Icons.account_balance_wallet_outlined,
                          title: 'My Wallet',
                          onTap: null,
                        ),
                        ProfileOptionTile(
                          icon: Icons.settings_outlined,
                          title: 'Settings',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SettingsScreen(),
                              ),
                            );
                          },
                        ),
                        ProfileOptionTile(
                          icon: Icons.help_outline,
                          title: 'Help Center',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const HelpCenterScreen(),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: screenHeight * 0.1),
                      ],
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
