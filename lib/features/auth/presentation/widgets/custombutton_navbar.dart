// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/car_provider.dart';

// class CustomBottomNavBar extends StatelessWidget {
//   const CustomBottomNavBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final carProvider = context.watch<CarProvider>();

//     final List<IconData> icons = [
//       Icons.home, // Home
//       Icons.favorite_border, // Favorite
//       Icons.chat_bubble_outline, // Chat
//       Icons.person_outline,
//       Icons.favorite_outline // Profile
//     ];

//     final List<IconData> selectedIcons = [
//       Icons.home,
//       Icons.favorite,
//       Icons.chat_bubble,
//       Icons.person,
//       Icons.favorite_outline,
    
//     ];

//     return Container(
//       height: 75,
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             spreadRadius: 1,
//             blurRadius: 10,
//             offset: const Offset(0, -3),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: List.generate(icons.length, (index) {
//           final isSelected = carProvider.currentIndex == index;
//           return Expanded(
//             child: GestureDetector(
//               onTap: () {
//                 carProvider.setCurrentIndex(index);
//               },
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: <Widget>[
//                   Icon(
//                     isSelected ? selectedIcons[index] : icons[index],
//                     color: isSelected
//                         ? Theme.of(context).primaryColor
//                         : Colors.grey.shade400,
//                     size: 28,
//                   ),
//                   if (isSelected)
//                     Container(
//                       margin: const EdgeInsets.only(top: 4),
//                       height: 5,
//                       width: 5,
//                       decoration: BoxDecoration(
//                         color: Theme.of(context).primaryColor,
//                         shape: BoxShape.circle,
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/car_provider.dart';
import '/features/auth/presentation/theme/color.dart'; 

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final carProvider = context.watch<CarProvider>();

    final List<IconData> icons = [
      Icons.home, // Home
      Icons.favorite_border, // Favorite
      Icons.chat_bubble_outline, // Chat
      Icons.person_outline, // Profile
      Icons.favorite_outline, 
    ];

    final List<IconData> selectedIcons = [
      Icons.home,
      Icons.favorite,
      Icons.chat_bubble,
      Icons.person,
      Icons.favorite_outline,
    ];

    return Container(
      height: 75,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: cream, 
        boxShadow: [
          BoxShadow(
            color: black.withOpacity(0.08), 
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(icons.length, (index) {
          final isSelected = carProvider.currentIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                carProvider.setCurrentIndex(index);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(
                    isSelected ? selectedIcons[index] : icons[index],
                    color: isSelected ? burgundy : grey.withOpacity(0.5),
                    size: 28,
                  ),
                  if (isSelected)
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      height: 5,
                      width: 5,
                      decoration: const BoxDecoration(
                        color: burgundy, 
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
