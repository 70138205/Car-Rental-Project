
// import 'package:flutter/material.dart';

// class TopBlueSection extends StatelessWidget {
//   final double height;
//   const TopBlueSection({super.key, this.height = 140.0});

//   @override
//   Widget build(BuildContext context) {
//     final double statusBarHeight = MediaQuery.of(context).padding.top;
//     return Container(
//       height: height,
//       padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
//       decoration: BoxDecoration(
//         color: Theme.of(context).primaryColor,
//         borderRadius: const BorderRadius.only(
//           bottomLeft: Radius.circular(35),
//           bottomRight: Radius.circular(35),
//         ),
//       ),
//       child: Column(
//         children: <Widget>[
//           _buildStatusBar(statusBarHeight, context),
//           const SizedBox(height: 20),
//           _buildHeaderRow(context),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatusBar(double statusBarHeight, BuildContext context) {
//     return SizedBox(
//       height: statusBarHeight > 0 ? statusBarHeight + 15 : 35,
//       child: Stack(
//         children: [
//           Positioned.fill(
//             child: Padding(
//               padding: EdgeInsets.only(top: statusBarHeight > 0 ? 10 : 0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     '9:41',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   Row(
//                     children: const [
//                       Icon(
//                         Icons.signal_cellular_alt,
//                         color: Colors.white,
//                         size: 20,
//                       ),
//                       SizedBox(width: 4),
//                       Icon(Icons.wifi, color: Colors.white, size: 20),
//                       SizedBox(width: 4),
//                       Icon(Icons.battery_full, color: Colors.white, size: 20),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Align(
//             alignment: Alignment.topCenter,
//             child: Container(
//               margin: EdgeInsets.only(top: statusBarHeight > 0 ? 0 : 5),
//               height: 25,
//               width: 140,
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 borderRadius: BorderRadius.circular(15),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeaderRow(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: <Widget>[
//         Row(
//           children: <Widget>[
//             const CircleAvatar(
//               radius: 25,
//               backgroundImage: AssetImage('assets/images/john.jpg'),
//               backgroundColor: Colors.white,
//             ),
//             const SizedBox(width: 12),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const <Widget>[
//                 Text(
//                   'Welcome john !',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 19,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   'Lorem Ipsum is simply dummy',
//                   style: TextStyle(
//                     color: Colors.white70,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         Container(
//           padding: const EdgeInsets.all(9),
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.3),
//             shape: BoxShape.circle,
//           ),
//           child: const Icon(
//             Icons.notifications_none_outlined,
//             color: Colors.white,
//             size: 26,
//           ),
//         ),
//       ],
//     );
//   }
// } // <-- Closing bracket for TopBlueSection class

// import 'package:flutter/material.dart';
// import 'package:car_rental_app/features/auth/presentation/pages/screens/notifications_screen.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Top Blue Section Demo',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: const [
//           TopBlueSection(), 
//           Expanded(child: Center(child: Text('Home Screen Content'))),
//         ],
//       ),
//     );
//   }
// }

// class TopBlueSection extends StatelessWidget {
//   final double height;
//   const TopBlueSection({super.key, this.height = 140.0});

//   @override
//   Widget build(BuildContext context) {
//     final double statusBarHeight = MediaQuery.of(context).padding.top;
//     return Container(
//       height: height,
//       padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
//       decoration: BoxDecoration(
//         color: Theme.of(context).primaryColor,
//         borderRadius: const BorderRadius.only(
//           bottomLeft: Radius.circular(35),
//           bottomRight: Radius.circular(35),
//         ),
//       ),
//       child: Column(
//         children: <Widget>[
//           _buildStatusBar(statusBarHeight, context),
//           const SizedBox(height: 20),
//           _buildHeaderRow(context),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatusBar(double statusBarHeight, BuildContext context) {
//     return SizedBox(
//       height: statusBarHeight > 0 ? statusBarHeight + 15 : 35,
//       child: Stack(
//         children: [
//           Positioned.fill(
//             child: Padding(
//               padding: EdgeInsets.only(top: statusBarHeight > 0 ? 10 : 0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     '9:41',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   Row(
//                     children: const [
//                       Icon(
//                         Icons.signal_cellular_alt,
//                         color: Colors.white,
//                         size: 20,
//                       ),
//                       SizedBox(width: 4),
//                       Icon(Icons.wifi, color: Colors.white, size: 20),
//                       SizedBox(width: 4),
//                       Icon(Icons.battery_full, color: Colors.white, size: 20),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Align(
//             alignment: Alignment.topCenter,
//             child: Container(
//               margin: EdgeInsets.only(top: statusBarHeight > 0 ? 0 : 5),
//               height: 25,
//               width: 140,
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 borderRadius: BorderRadius.circular(15),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeaderRow(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: <Widget>[
//         Row(
//           children: <Widget>[
//             const CircleAvatar(
//               radius: 25,
//               backgroundImage: AssetImage('assets/images/john.jpg'),
//               backgroundColor: Colors.white,
//             ),
//             const SizedBox(width: 12),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const <Widget>[
//                 Text(
//                   'Welcome john !',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 19,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   'Lorem Ipsum is simply dummy',
//                   style: TextStyle(
//                     color: Colors.white70,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         GestureDetector(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => const MyNotificationsScreen(),
//               ),
//             );
//           },
//           child: Container(
//             padding: const EdgeInsets.all(9),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.3),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons.notifications_none_outlined,
//               color: Colors.white,
//               size: 26,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:car_rental_app/features/auth/presentation/pages/screens/notifications_screen.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Top Blue Section Demo',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: const [
//           TopBlueSection(),
//           Expanded(child: Center(child: Text('Home Screen Content'))),
//         ],
//       ),
//     );
//   }
// }

// class TopBlueSection extends StatelessWidget {
//   final double height;
//   const TopBlueSection({super.key, this.height = 140.0});

//   @override
//   Widget build(BuildContext context) {
//     final double statusBarHeight = MediaQuery.of(context).padding.top;
//     return Container(
//       height: height,
//       padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
//       decoration: BoxDecoration(
//         color: Theme.of(context).primaryColor,
//         borderRadius: const BorderRadius.only(
//           bottomLeft: Radius.circular(35),
//           bottomRight: Radius.circular(35),
//         ),
//       ),
//       child: Column(
//         children: <Widget>[
//           _buildStatusBar(statusBarHeight, context),
//           const SizedBox(height: 20),
//           _buildHeaderRow(context),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatusBar(double statusBarHeight, BuildContext context) {
//     return SizedBox(
//       height: statusBarHeight > 0 ? statusBarHeight + 15 : 35,
//       child: Stack(
//         children: [
//           Positioned.fill(
//             child: Padding(
//               padding: EdgeInsets.only(top: statusBarHeight > 0 ? 10 : 0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     '9:41',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   Row(
//                     children: const [
//                       Icon(
//                         Icons.signal_cellular_alt,
//                         color: Colors.white,
//                         size: 20,
//                       ),
//                       SizedBox(width: 4),
//                       Icon(Icons.wifi, color: Colors.white, size: 20),
//                       SizedBox(width: 4),
//                       Icon(Icons.battery_full, color: Colors.white, size: 20),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Align(
//             alignment: Alignment.topCenter,
//             child: Container(
//               margin: EdgeInsets.only(top: statusBarHeight > 0 ? 0 : 5),
//               height: 25,
//               width: 140,
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 borderRadius: BorderRadius.circular(15),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeaderRow(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: <Widget>[
//         Row(
//           children: <Widget>[
//             const CircleAvatar(
//               radius: 25,
//               backgroundImage: AssetImage('assets/images/john.jpg'),
//               backgroundColor: Colors.white,
//             ),
//             const SizedBox(width: 12),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const <Widget>[
//                 Text(
//                   'Welcome john !',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 19,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   'Lorem Ipsum is simply dummy',
//                   style: TextStyle(
//                     color: Colors.white70,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         GestureDetector(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => const MyNotificationsScreen(),
//               ),
//             );
//           },
//           child: Container(
//             padding: const EdgeInsets.all(9),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.3),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons.notifications_none_outlined,
//               color: Colors.white,
//               size: 26,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:car_rental_app/features/auth/presentation/pages/screens/notifications_screen.dart';
import '/features/auth/presentation/theme/color.dart'; // <-- import your new colors file

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Top Burgundy Section Demo',
      theme: ThemeData(
        primaryColor: burgundy,
        scaffoldBackgroundColor: cream,
        fontFamily: 'Montserrat',
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: Column(
        children: const [
          TopBurgundySection(),
          Expanded(
            child: Center(
              child: Text(
                'Home Screen Content',
                style: TextStyle(
                  color: black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TopBurgundySection extends StatelessWidget {
  final double height;
  const TopBurgundySection({super.key, this.height = 140.0});

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    return Container(
      height: height,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
      decoration: const BoxDecoration(
        color: burgundy,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),
      child: Column(
        children: <Widget>[
          _buildStatusBar(statusBarHeight, context),
          const SizedBox(height: 20),
          _buildHeaderRow(context),
        ],
      ),
    );
  }

  Widget _buildStatusBar(double statusBarHeight, BuildContext context) {
    return SizedBox(
      height: statusBarHeight > 0 ? statusBarHeight + 15 : 35,
      child: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.only(top: statusBarHeight > 0 ? 10 : 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    '9:41',
                    style: TextStyle(
                      color: cream, 
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.signal_cellular_alt,
                        color: cream, 
                        size: 20,
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.wifi, color: cream, size: 20),
                      SizedBox(width: 4),
                      Icon(Icons.battery_full, color: cream, size: 20),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              margin: EdgeInsets.only(top: statusBarHeight > 0 ? 0 : 5),
              height: 25,
              width: 140,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            const CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage('assets/images/john.jpg'),
              backgroundColor: cream, 
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const <Widget>[
                Text(
                  'Welcome john !',
                  style: TextStyle(
                    color: cream, 
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Lorem Ipsum is simply dummy',
                  style: TextStyle(
                    color: Color(0xFFFFF9E6), 
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MyNotificationsScreen(),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: cream.withOpacity(0.3), 
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications_none_outlined,
              color: cream, 
              size: 26,
            ),
          ),
        ),
      ],
    );
  }
}
