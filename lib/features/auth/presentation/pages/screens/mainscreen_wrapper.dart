// import 'package:car_rental_app/features/auth/presentation/pages/screens/chat_screen.dart';
// import 'package:car_rental_app/features/auth/presentation/pages/screens/profile_screen/profile_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '/features/auth/presentation/providers/car_provider.dart';
// import '/features/auth/presentation/widgets/custombutton_navbar.dart';
// import 'home_screen.dart';
// import 'favourite_screen.dart';

// class MainScreenWrapper extends StatelessWidget {
//   const MainScreenWrapper({super.key});

//   final List<Widget> _screens = const [
//     HomeScreen(),
//     FavoritesScreen(),

//     ProfileScreen(),
//     Placeholder(
//       child: Center(child: Text('Chat Screen')),
//       color: Colors.white,
//     ),
//     Placeholder(
//       child: Center(child: Text('Profile Screen')),
//       color: Colors.white,
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<CarProvider>(
//       builder: (context, provider, child) {
//         return Scaffold(
//           body: IndexedStack(index: provider.currentIndex, children: _screens),
//           bottomNavigationBar: const CustomBottomNavBar(),
//         );
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/features/auth/presentation/pages/screens/home_screen.dart';
import '/features/auth/presentation/pages/screens/favourite_screen.dart';
import '/features/auth/presentation/pages/screens/profile_screen/profile_screen.dart';
import '/features/auth/presentation/pages/screens/chat_screen.dart'; 
import '/features/auth/presentation/pages/screens/wishlist_screen.dart';
import '/features/auth/presentation/providers/car_provider.dart';
import '/features/auth/presentation/widgets/custombutton_navbar.dart';

class MainScreenWrapper extends StatelessWidget {
  const MainScreenWrapper({super.key});

  final List<Widget> _screens = const [
    HomeScreen(), 
    FavoritesScreen(), 
    ChatListScreen(), 
    ProfileScreen(),
    MyWishlistScreen(), 
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<CarProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          body: IndexedStack(index: provider.currentIndex, children: _screens),
          bottomNavigationBar: const CustomBottomNavBar(),
        );
      },
    );
  }
}
