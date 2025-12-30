// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// const Color primaryBlue = Color(0xFF1565C0);
// const Color primaryYellow = Color(0xFFFFC107); 
// const Color primaryGreen = Color(0xFF388E3C); 
// enum NotificationType { order, general, promotion, account }

// class NotificationItem {
//   final String title;
//   final String body;
//   final String timeAgo;
//   final NotificationType type;
//   bool isRead;

//   NotificationItem({
//     required this.title,
//     required this.body,
//     required this.timeAgo,
//     required this.type,
//     this.isRead = false,
//   });
// }
// final List<NotificationItem> allNotifications = [
//   NotificationItem(
//     title: 'Order Delivered Successfully!',
//     body: 'Your new car key fob has been delivered. Enjoy the ride!',
//     timeAgo: '5 min ago',
//     type: NotificationType.order,
//     isRead: false,
//   ),
//   NotificationItem(
//     title: 'New Price Drop Alert!',
//     body: 'The BMW M3 in your Wishlist just dropped \$5000. Check it out now.',
//     timeAgo: '1 hour ago',
//     type: NotificationType.promotion,
//     isRead: false,
//   ),
//   NotificationItem(
//     title: 'Profile Updated',
//     body: 'Your payment information was successfully updated on 29 Oct.',
//     timeAgo: 'Yesterday',
//     type: NotificationType.account,
//     isRead: true,
//   ),
//   NotificationItem(
//     title: 'Weekend Sale: 15% OFF',
//     body: 'Get a flat 15% off on all SUV models this weekend only!',
//     timeAgo: '2 days ago',
//     type: NotificationType.promotion,
//     isRead: true,
//   ),
//   NotificationItem(
//     title: 'System Maintenance',
//     body: 'Scheduled maintenance tonight from 2 AM to 4 AM.',
//     timeAgo: '4 days ago',
//     type: NotificationType.general,
//     isRead: true,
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
// class MyNotificationsScreen extends StatefulWidget {
//   const MyNotificationsScreen({Key? key}) : super(key: key);

//   @override
//   State<MyNotificationsScreen> createState() => _MyNotificationsScreenState();
// }

// class _MyNotificationsScreenState extends State<MyNotificationsScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   late List<NotificationItem> _currentNotifications;

//   @override
//   void initState() {
//     super.initState();
//     _currentNotifications = allNotifications
//         .map(
//           (n) => NotificationItem(
//             title: n.title,
//             body: n.body,
//             timeAgo: n.timeAgo,
//             type: n.type,
//             isRead: n.isRead,
//           ),
//         )
//         .toList();
//     _tabController = TabController(length: 2, vsync: this);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   void _markAllAsRead() {
//     setState(() {
//       for (var notification in _currentNotifications) {
//         notification.isRead = true;
//       }
//     });
//   }
//   List<NotificationItem> _getFilteredNotifications(bool showUnreadOnly) {
//     if (showUnreadOnly) {
//       return _currentNotifications.where((n) => !n.isRead).toList();
//     }
//     return _currentNotifications;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           CustomStatusBar(
//             title: "My Notifications",
//             onBack: () => Navigator.pop(context),
//           ),
//           _buildTabBarWithAction(),
//           Expanded(
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 _NotificationList(
//                   notifications: _getFilteredNotifications(false),
//                   onTapNotification: _toggleNotificationReadStatus,
//                 ),
//                 _NotificationList(
//                   notifications: _getFilteredNotifications(true),
//                   onTapNotification: _toggleNotificationReadStatus,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _toggleNotificationReadStatus(NotificationItem item) {
//     setState(() {
//       item.isRead = !item.isRead;
//     });
//   }

//   Widget _buildTabBarWithAction() {
//     final hasUnread = _currentNotifications.any((n) => !n.isRead);

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade200,
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Container(
//               height: 40,
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: TabBar(
//                 controller: _tabController,
//                 indicatorSize: TabBarIndicatorSize.tab,
//                 indicator: BoxDecoration(
//                   borderRadius: BorderRadius.circular(20),
//                   color: primaryBlue,
//                 ),
//                 labelColor: Colors.white,
//                 unselectedLabelColor: Colors.black,
//                 labelStyle: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 13,
//                 ),
//                 tabs: const [
//                   Tab(text: 'All'),
//                   Tab(text: 'Unread'),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),
//           TextButton(
//             onPressed: hasUnread ? _markAllAsRead : null,
//             style: TextButton.styleFrom(
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//               minimumSize: Size.zero,
//               tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//             ),
//             child: Text(
//               'Mark All Read',
//               style: TextStyle(
//                 color: hasUnread ? primaryBlue : Colors.grey.shade400,
//                 fontWeight: FontWeight.w600,
//                 fontSize: 13,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// class _NotificationList extends StatelessWidget {
//   final List<NotificationItem> notifications;
//   final Function(NotificationItem) onTapNotification;

//   const _NotificationList({
//     required this.notifications,
//     required this.onTapNotification,
//   });

//   @override
//   Widget build(BuildContext context) {
//     if (notifications.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.notifications_none,
//               size: 50,
//               color: Colors.grey.shade300,
//             ),
//             const SizedBox(height: 10),
//             Text(
//               'No Notifications Found',
//               style: TextStyle(fontSize: 18, color: Colors.grey.shade500),
//             ),
//           ],
//         ),
//       );
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.only(top: 8),
//       itemCount: notifications.length,
//       itemBuilder: (context, index) {
//         final item = notifications[index];
//         return _buildNotificationCard(item);
//       },
//     );
//   }

//   Widget _buildNotificationCard(NotificationItem item) {

//     IconData icon;
//     Color iconColor;
//     switch (item.type) {
//       case NotificationType.order:
//         icon = Icons.local_shipping;
//         iconColor = primaryGreen;
//         break;
//       case NotificationType.promotion:
//         icon = Icons.local_offer;
//         iconColor = Colors.red.shade700;
//         break;
//       case NotificationType.account:
//         icon = Icons.person;
//         iconColor = primaryBlue;
//         break;
//       case NotificationType.general:
//       default:
//         icon = Icons.info;
//         iconColor = primaryYellow;
//         break;
//     }
//     final unreadColor = item.isRead
//         ? Colors.transparent
//         : primaryBlue.withOpacity(0.1);
//     final dotColor = item.isRead ? Colors.transparent : primaryBlue;

//     return InkWell(
//       onTap: () => onTapNotification(item),
//       child: Container(
//         color: unreadColor,
//         padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [

//             Container(
//               margin: const EdgeInsets.only(top: 6),
//               width: 8,
//               height: 8,
//               decoration: BoxDecoration(
//                 color: dotColor,
//                 shape: BoxShape.circle,
//               ),
//             ),
//             const SizedBox(width: 12),
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: iconColor.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(icon, color: iconColor, size: 24),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Expanded(
//                         child: Text(
//                           item.title,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             fontWeight: item.isRead
//                                 ? FontWeight.w500
//                                 : FontWeight.bold,
//                             fontSize: 15,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       Text(
//                         item.timeAgo,
//                         style: TextStyle(
//                           fontSize: 11,
//                           color: Colors.grey.shade600,
//                           fontWeight: item.isRead
//                               ? FontWeight.normal
//                               : FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     item.body,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontSize: 13,
//                       color: Colors.grey.shade700,
//                       fontWeight: item.isRead
//                           ? FontWeight.normal
//                           : FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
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
//       title: 'Notification Screen App',
//       theme: ThemeData(
//         useMaterial3: true,
//         fontFamily: 'Roboto',
//         primarySwatch: Colors.blue,
//       ),
//       home: const MyNotificationsScreen(),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/features/auth/presentation/theme/color.dart';  // <-- import your color file

enum NotificationType { order, general, promotion, account }

class NotificationItem {
  final String title;
  final String body;
  final String timeAgo;
  final NotificationType type;
  bool isRead;

  NotificationItem({
    required this.title,
    required this.body,
    required this.timeAgo,
    required this.type,
    this.isRead = false,
  });
}

final List<NotificationItem> allNotifications = [
  NotificationItem(
    title: 'Order Delivered Successfully!',
    body: 'Your new car key fob has been delivered. Enjoy the ride!',
    timeAgo: '5 min ago',
    type: NotificationType.order,
  ),
  NotificationItem(
    title: 'New Price Drop Alert!',
    body: 'The BMW M3 in your Wishlist just dropped \$5000. Check it out now.',
    timeAgo: '1 hour ago',
    type: NotificationType.promotion,
  ),
  NotificationItem(
    title: 'Profile Updated',
    body: 'Your payment information was successfully updated on 29 Oct.',
    timeAgo: 'Yesterday',
    type: NotificationType.account,
    isRead: true,
  ),
  NotificationItem(
    title: 'Weekend Sale: 15% OFF',
    body: 'Get a flat 15% off on all SUV models this weekend only!',
    timeAgo: '2 days ago',
    type: NotificationType.promotion,
    isRead: true,
  ),
  NotificationItem(
    title: 'System Maintenance',
    body: 'Scheduled maintenance tonight from 2 AM to 4 AM.',
    timeAgo: '4 days ago',
    type: NotificationType.general,
    isRead: true,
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
          // Top Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                '9:41',
                style: TextStyle(
                  color: white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              Row(
                children: [
                  Icon(Icons.signal_cellular_4_bar, color: white, size: 18),
                  SizedBox(width: 4),
                  Icon(Icons.wifi, color: white, size: 18),
                  SizedBox(width: 4),
                  Icon(Icons.battery_full, color: white, size: 18),
                ],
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

class MyNotificationsScreen extends StatefulWidget {
  const MyNotificationsScreen({Key? key}) : super(key: key);

  @override
  State<MyNotificationsScreen> createState() => _MyNotificationsScreenState();
}

class _MyNotificationsScreenState extends State<MyNotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<NotificationItem> _currentNotifications;

  @override
  void initState() {
    super.initState();
    _currentNotifications = List.from(allNotifications);
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _markAllAsRead() {
    setState(() {
      for (var notification in _currentNotifications) {
        notification.isRead = true;
      }
    });
  }

  List<NotificationItem> _getFilteredNotifications(bool showUnreadOnly) {
    if (showUnreadOnly) {
      return _currentNotifications.where((n) => !n.isRead).toList();
    }
    return _currentNotifications;
  }

  void _toggleNotificationReadStatus(NotificationItem item) {
    setState(() {
      item.isRead = !item.isRead;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamLight,
      body: Column(
        children: [
          CustomStatusBar(
            title: "My Notifications",
            onBack: () => Navigator.pop(context),
          ),
          _buildTabBarWithAction(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _NotificationList(
                  notifications: _getFilteredNotifications(false),
                  onTapNotification: _toggleNotificationReadStatus,
                ),
                _NotificationList(
                  notifications: _getFilteredNotifications(true),
                  onTapNotification: _toggleNotificationReadStatus,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBarWithAction() {
    final hasUnread = _currentNotifications.any((n) => !n.isRead);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: white,
        boxShadow: [
          BoxShadow(
            color: grey.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: cream,
                borderRadius: BorderRadius.circular(20),
              ),
              child: TabBar(
                controller: _tabController,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: burgundy,
                ),
                labelColor: white,
                unselectedLabelColor: black,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                tabs: const [
                  Tab(text: 'All'),
                  Tab(text: 'Unread'),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          TextButton(
            onPressed: hasUnread ? _markAllAsRead : null,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              'Mark All Read',
              style: TextStyle(
                color: hasUnread ? burgundy : grey,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationList extends StatelessWidget {
  final List<NotificationItem> notifications;
  final Function(NotificationItem) onTapNotification;

  const _NotificationList({
    required this.notifications,
    required this.onTapNotification,
  });

  @override
  Widget build(BuildContext context) {
    if (notifications.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.notifications_none, size: 50, color: grey),
            SizedBox(height: 10),
            Text(
              'No Notifications Found',
              style: TextStyle(fontSize: 18, color: grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final item = notifications[index];
        return _buildNotificationCard(item);
      },
    );
  }

  Widget _buildNotificationCard(NotificationItem item) {
    IconData icon;
    Color iconColor;

    switch (item.type) {
      case NotificationType.order:
        icon = Icons.local_shipping;
        iconColor = successGreen;
        break;
      case NotificationType.promotion:
        icon = Icons.local_offer;
        iconColor = errorRed;
        break;
      case NotificationType.account:
        icon = Icons.person;
        iconColor = burgundy;
        break;
      case NotificationType.general:
      default:
        icon = Icons.info;
        iconColor = accentGold;
        break;
    }

    final unreadColor = item.isRead ? transparent : burgundy.withOpacity(0.06);
    final dotColor = item.isRead ? transparent : burgundy;

    return InkWell(
      onTap: () => onTapNotification(item),
      child: Container(
        color: unreadColor,
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 6),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: item.isRead
                                ? FontWeight.w500
                                : FontWeight.bold,
                            fontSize: 15,
                            color: black,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.timeAgo,
                        style: TextStyle(
                          fontSize: 11,
                          color: grey,
                          fontWeight: item.isRead
                              ? FontWeight.normal
                              : FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: black.withOpacity(0.7),
                      fontWeight: item.isRead
                          ? FontWeight.normal
                          : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
      title: 'Notification Screen App',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        primaryColor: burgundy,
        scaffoldBackgroundColor: creamLight,
      ),
      home: const MyNotificationsScreen(),
    );
  }
}
