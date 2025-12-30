
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/password_manager_screen.dart';
// const Color primaryBlue = Color(0xFF007AFF);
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
// class SettingsOptionTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final VoidCallback? onTap;

//   const SettingsOptionTile({
//     Key? key,
//     required this.icon,
//     required this.title,
//     this.onTap,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: ListTile(
//         leading: Icon(icon, color: Colors.black87, size: 28),
//         title: Text(
//           title,
//           style: const TextStyle(
//             fontSize: 16,
//             color: Colors.black87,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         trailing: const Icon(
//           Icons.arrow_forward_ios,
//           size: 18,
//           color: Colors.grey,
//         ),
//         onTap: onTap,
//         contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
//       ),
//     );
//   }
// }
// class SettingsScreen extends StatelessWidget {
//   const SettingsScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: 'Settings',
//             onBack: () => Navigator.pop(context),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 20.0,
//                 vertical: 10.0,
//               ),
//               child: Column(
//                 children: [
//                   SettingsOptionTile(
//                     icon: Icons.notifications_none_outlined,
//                     title: 'Notification Settings',
//                     onTap: () {
//                       print('Navigate to Notification Settings');
//                     },
//                   ),
//                   Divider(color: Colors.grey.shade200, height: 1),
//                   SettingsOptionTile(
//                     icon: Icons.vpn_key_outlined,
//                     title: 'Password Manager',
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => const PasswordManagerScreen(),
//                         ),
//                       );
//                     },
//                   ),
//                   Divider(color: Colors.grey.shade200, height: 1),
//                   SettingsOptionTile(
//                     icon: Icons.delete_outline,
//                     title: 'Delete Account',
//                     onTap: () {
//                       print('Trigger Delete Account');
//                     },
//                   ),
//                   Divider(color: Colors.grey.shade200, height: 1),

//                   const SizedBox(height: 30),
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
import '/features/auth/presentation/theme/color.dart';
import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/password_manager_screen.dart';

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
          // Top fake status bar indicators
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

          // Title row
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

class SettingsOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const SettingsOptionTile({
    Key? key,
    required this.icon,
    required this.title,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: ListTile(
        leading: Icon(icon, color: textColor, size: 28),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            color: black,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18, color: grey),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: Column(
        children: [
          CustomStatusBar(
            title: 'Settings',
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 10.0,
              ),
              child: Column(
                children: [
                  SettingsOptionTile(
                    icon: Icons.notifications_none_outlined,
                    title: 'Notification Settings',
                    onTap: () {
                      print('Navigate to Notification Settings');
                    },
                  ),
                  const Divider(color: silver, height: 1),
                  SettingsOptionTile(
                    icon: Icons.vpn_key_outlined,
                    title: 'Password Manager',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PasswordManagerScreen(),
                        ),
                      );
                    },
                  ),
                  const Divider(color: silver, height: 1),
                  SettingsOptionTile(
                    icon: Icons.delete_outline,
                    title: 'Delete Account',
                    onTap: () {
                      print('Trigger Delete Account');
                    },
                  ),
                  const Divider(color: silver, height: 1),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

