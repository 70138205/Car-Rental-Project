
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// // Import the new chat data screen
// import 'chat_data_screen.dart';

// // --- SHARED CONSTANTS ---
// const Color primaryBlue = Color(0xFF1E88E5);
// const Color screenBackgroundColor = Color(0xFFF5F5F5);
// const Color cardColor = Colors.white;

// // --- MOCK DATA ---
// class ChatUser {
//   final String name;
//   final String lastMessage;
//   final String time;

//   ChatUser({required this.name, required this.lastMessage, required this.time});
// }

// final List<ChatUser> mockChats = [
//   ChatUser(
//     name: 'Carla Schoen',
//     lastMessage: 'Perfect, will check it',
//     time: '09:34 PM',
//   ),
//   ChatUser(name: 'Sheila Lemke', lastMessage: 'Thanks', time: '09:34 PM'),
//   ChatUser(
//     name: 'Deanna Botsford V',
//     lastMessage: 'Welcome!',
//     time: '09:34 PM',
//   ),
//   ChatUser(
//     name: 'Mr. Katie Bergnaum',
//     lastMessage: 'Good Morning!',
//     time: '09:34 PM',
//   ),
//   ChatUser(
//     name: 'Armando Ferry',
//     lastMessage: 'Share Image Please!',
//     time: '09:34 PM',
//   ),
//   ChatUser(name: 'Annette Fritsch', lastMessage: 'Thanks!', time: '09:34 PM'),
//   // Duplicating for scrolling effect
//   ChatUser(name: 'Annette Fritsch', lastMessage: 'Thanks!', time: '09:34 PM'),
//   ChatUser(
//     name: 'John Doe',
//     lastMessage: 'See you tomorrow.',
//     time: '09:30 PM',
//   ),
//   ChatUser(name: 'Jane Smith', lastMessage: 'Got it!', time: '09:25 PM'),
// ];

// // --- Custom Status Bar (Reused for consistent top bar look) ---
// class CustomStatusBar extends StatelessWidget {
//   final String title;
//   final VoidCallback? onBack;
//   final Color titleColor;
//   final Color backgroundColor;
//   final Widget? trailing;

//   const CustomStatusBar({
//     required this.title,
//     this.onBack,
//     this.titleColor = Colors.black,
//     this.backgroundColor = cardColor,
//     this.trailing,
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
//       color: backgroundColor,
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
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               GestureDetector(
//                 onTap: onBack,
//                 child: Icon(Icons.arrow_back, color: titleColor, size: 26),
//               ),
//               const SizedBox(width: 20),
//               Expanded(
//                 child: Text(
//                   title,
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 20,
//                     color: titleColor,
//                   ),
//                 ),
//               ),
//               if (trailing != null) trailing!,
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- Chat List Item Widget ---
// class ChatListItem extends StatelessWidget {
//   final ChatUser chat;
//   final VoidCallback onTap;

//   const ChatListItem({required this.chat, required this.onTap, super.key});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
//         decoration: BoxDecoration(
//           color: cardColor,
//           border: Border(
//             bottom: BorderSide(color: Colors.grey.shade200, width: 1),
//           ),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Placeholder for Profile Image (Circular Avatar)
//             Container(
//               width: 50,
//               height: 50,
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade300,
//                 shape: BoxShape.circle,
//                 border: Border.all(color: Colors.grey.shade400, width: 1.5),
//               ),
//             ),
//             const SizedBox(width: 15),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // User Name
//                   Text(
//                     chat.name,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   // Last Message
//                   Text(
//                     chat.lastMessage,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 10),
//             // Time Stamp
//             Text(
//               chat.time,
//               style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // --- MAIN CHAT LIST SCREEN ---
// class ChatListScreen extends StatelessWidget {
//   const ChatListScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           // 1. Custom Status Bar (9:41, Battery, Back Button, Title)
//           CustomStatusBar(
//             title: 'Chat',
//             onBack: () => Navigator.maybePop(context),
//           ),

//           // 2. Search Bar
//           Padding(
//             padding: const EdgeInsets.only(
//               left: 20.0,
//               right: 20.0,
//               bottom: 20.0,
//             ),
//             child: Container(
//               height: 50,
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade200,
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.search, color: Colors.grey.shade500, size: 24),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: TextField(
//                       decoration: InputDecoration(
//                         hintText: 'Search Seller',
//                         hintStyle: TextStyle(color: Colors.grey.shade500),
//                         border: InputBorder.none,
//                       ),
//                       style: const TextStyle(color: Colors.black87),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // 3. Chat List
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: cardColor,
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(30),
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, -5),
//                   ),
//                 ],
//               ),
//               child: ClipRRect(
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(30),
//                 ),
//                 child: ListView.builder(
//                   padding: EdgeInsets.zero,
//                   itemCount: mockChats.length,
//                   itemBuilder: (context, index) {
//                     final chat = mockChats[index];
//                     return ChatListItem(
//                       chat: chat,
//                       onTap: () {
//                         // --- NAVIGATION LOGIC ADDED HERE ---
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => ChatDataScreen(user: chat),
//                           ),
//                         );
//                       },
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ),

//           // 4. Bottom Navigation Bar (Placeholder)
//           Container(
//             height: 65,
//             padding: const EdgeInsets.only(bottom: 5),
//             decoration: BoxDecoration(
//               color: cardColor,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   blurRadius: 8,
//                   offset: const Offset(0, -2),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _buildNavItem(Icons.home_outlined, 'Home', false),
//                 _buildNavItem(Icons.explore_outlined, 'Explore', false),
//                 _buildNavItem(Icons.favorite_border, 'Wishlist', false),
//                 _buildNavItem(Icons.chat_bubble, 'Chat', true), // Active
//                 _buildNavItem(Icons.person_outline, 'Profile', false),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildNavItem(IconData icon, String label, bool isActive) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(
//           icon,
//           color: isActive ? primaryBlue : Colors.grey.shade600,
//           size: 26,
//         ),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 10,
//             color: isActive ? primaryBlue : Colors.grey.shade600,
//           ),
//         ),
//       ],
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
//       title: 'Chat App Demo',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primarySwatch: Colors.blue,
//       ),
//       home: const ChatListScreen(),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// import 'chat_data_screen.dart';
// const Color primaryBlue = Color(0xFF1565C0);
// const Color screenBackgroundColor = Color(0xFFF5F5F5);
// const Color cardColor = Colors.white;
// class ChatUser {
//   final String name;
//   final String lastMessage;
//   final String time;

//   ChatUser({required this.name, required this.lastMessage, required this.time});
// }

// final List<ChatUser> mockChats = [
//   ChatUser(
//     name: 'Carla Schoen',
//     lastMessage: 'Perfect, will check it',
//     time: '09:34 PM',
//   ),
//   ChatUser(name: 'Sheila Lemke', lastMessage: 'Thanks', time: '09:34 PM'),
//   ChatUser(
//     name: 'Deanna Botsford V',
//     lastMessage: 'Welcome!',
//     time: '09:34 PM',
//   ),
//   ChatUser(
//     name: 'Mr. Katie Bergnaum',
//     lastMessage: 'Good Morning!',
//     time: '09:34 PM',
//   ),
//   ChatUser(
//     name: 'Armando Ferry',
//     lastMessage: 'Share Image Please!',
//     time: '09:34 PM',
//   ),
//   ChatUser(name: 'Annette Fritsch', lastMessage: 'Thanks!', time: '09:34 PM'),
//   ChatUser(
//     name: 'John Doe',
//     lastMessage: 'See you tomorrow.',
//     time: '09:30 PM',
//   ),
//   ChatUser(name: 'Jane Smith', lastMessage: 'Got it!', time: '09:25 PM'),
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
// class ChatListItem extends StatelessWidget {
//   final ChatUser chat;
//   final VoidCallback onTap;

//   const ChatListItem({required this.chat, required this.onTap, super.key});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
//         decoration: BoxDecoration(
//           color: cardColor,
//           border: Border(
//             bottom: BorderSide(color: Colors.grey.shade200, width: 1),
//           ),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Placeholder for Profile Image
//             Container(
//               width: 50,
//               height: 50,
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade300,
//                 shape: BoxShape.circle,
//                 border: Border.all(color: Colors.grey.shade400, width: 1.5),
//               ),
//             ),
//             const SizedBox(width: 15),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     chat.name,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     chat.lastMessage,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 10),
//             Text(
//               chat.time,
//               style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// class ChatListScreen extends StatelessWidget {
//   const ChatListScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: screenBackgroundColor,
//       body: Column(
//         children: [
//           // ✅ Custom Blue Status Bar
//           CustomStatusBar(
//             title: 'Chat',
//             onBack: () => Navigator.maybePop(context),
//           ),

//           // 🔍 Search Bar
//           Padding(
//             padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
//             child: Container(
//               height: 50,
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade200,
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.search, color: Colors.grey.shade500, size: 24),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: TextField(
//                       decoration: InputDecoration(
//                         hintText: 'Search Seller',
//                         hintStyle: TextStyle(color: Colors.grey.shade500),
//                         border: InputBorder.none,
//                       ),
//                       style: const TextStyle(color: Colors.black87),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // 💬 Chat List
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: cardColor,
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(30),
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, -5),
//                   ),
//                 ],
//               ),
//               child: ClipRRect(
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(30),
//                 ),
//                 child: ListView.builder(
//                   padding: EdgeInsets.zero,
//                   itemCount: mockChats.length,
//                   itemBuilder: (context, index) {
//                     final chat = mockChats[index];
//                     return ChatListItem(
//                       chat: chat,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => ChatDataScreen(user: chat),
//                           ),
//                         );
//                       },
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ),

//           // ⚙️ Bottom Navigation Bar
//           // Container(
//           //   height: 65,
//           //   padding: const EdgeInsets.only(bottom: 5),
//           //   decoration: BoxDecoration(
//           //     color: cardColor,
//           //     boxShadow: [
//           //       BoxShadow(
//           //         color: Colors.black.withOpacity(0.1),
//           //         blurRadius: 8,
//           //         offset: const Offset(0, -2),
//           //       ),
//           //     ],
//           //   ),
//           //   child: Row(
//           //     mainAxisAlignment: MainAxisAlignment.spaceAround,
//           //     children: [
//           //       _buildNavItem(Icons.home_outlined, 'Home', false),
//           //       _buildNavItem(Icons.explore_outlined, 'Explore', false),
//           //       _buildNavItem(Icons.favorite_border, 'Wishlist', false),
//           //       _buildNavItem(Icons.chat_bubble, 'Chat', true),
//           //       _buildNavItem(Icons.person_outline, 'Profile', false),
//           //     ],
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }

//   Widget _buildNavItem(IconData icon, String label, bool isActive) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(
//           icon,
//           color: isActive ? primaryBlue : Colors.grey.shade600,
//           size: 26,
//         ),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 10,
//             color: isActive ? primaryBlue : Colors.grey.shade600,
//           ),
//         ),
//       ],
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
//       title: 'Chat App Demo',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primarySwatch: Colors.blue,
//       ),
//       home: const ChatListScreen(),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/features/auth/presentation/theme/color.dart'; // <-- Import your shared color file

import 'chat_data_screen.dart';

class ChatUser {
  final String name;
  final String lastMessage;
  final String time;

  ChatUser({required this.name, required this.lastMessage, required this.time});
}

// Mock Data
final List<ChatUser> mockChats = [
  ChatUser(
    name: 'Carla Schoen',
    lastMessage: 'Perfect, will check it',
    time: '09:34 PM',
  ),
  ChatUser(name: 'Sheila Lemke', lastMessage: 'Thanks', time: '09:34 PM'),
  ChatUser(
    name: 'Deanna Botsford V',
    lastMessage: 'Welcome!',
    time: '09:34 PM',
  ),
  ChatUser(
    name: 'Mr. Katie Bergnaum',
    lastMessage: 'Good Morning!',
    time: '09:34 PM',
  ),
  ChatUser(
    name: 'Armando Ferry',
    lastMessage: 'Share Image Please!',
    time: '09:34 PM',
  ),
  ChatUser(name: 'Annette Fritsch', lastMessage: 'Thanks!', time: '09:34 PM'),
  ChatUser(
    name: 'John Doe',
    lastMessage: 'See you tomorrow.',
    time: '09:30 PM',
  ),
  ChatUser(name: 'Jane Smith', lastMessage: 'Got it!', time: '09:25 PM'),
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
          // Top mini bar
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

class ChatListItem extends StatelessWidget {
  final ChatUser chat;
  final VoidCallback onTap;

  const ChatListItem({required this.chat, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        decoration: BoxDecoration(
          color: white,
          border: Border(
            bottom: BorderSide(color: grey.withOpacity(0.2), width: 1),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile placeholder
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: grey.withOpacity(0.3),
                shape: BoxShape.circle,
                border: Border.all(color: grey.withOpacity(0.5), width: 1.5),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chat.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    chat.lastMessage,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      color: grey.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              chat.time,
              style: TextStyle(fontSize: 12, color: grey.withOpacity(0.6)),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: Column(
        children: [
          // Custom top bar
          CustomStatusBar(
            title: 'Chat',
            onBack: () => Navigator.maybePop(context),
          ),

          // Search bar
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: grey.withOpacity(0.15),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, color: grey.withOpacity(0.6), size: 24),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search Seller',
                        hintStyle: TextStyle(color: grey.withOpacity(0.6)),
                        border: InputBorder.none,
                      ),
                      style: const TextStyle(color: black),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Chat list container
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: mockChats.length,
                  itemBuilder: (context, index) {
                    final chat = mockChats[index];
                    return ChatListItem(
                      chat: chat,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatDataScreen(user: chat),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// App entry point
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
      title: 'Chat App Demo',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        primaryColor: burgundy,
      ),
      home: const ChatListScreen(),
    );
  }
}
