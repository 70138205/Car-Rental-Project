// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '/features/auth/presentation/providers/car_provider.dart';
// import '/features/auth/presentation/widgets/car_card.dart';

// class FavoritesScreen extends StatelessWidget {
//   const FavoritesScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final favoriteCars = context.watch<CarProvider>().favoriteCars;
//     final carProvider = context.read<CarProvider>();

//     return Scaffold(
//       appBar: AppBar(
//         toolbarHeight: 90,
//         backgroundColor: Theme.of(context).primaryColor,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () {
//             carProvider.setCurrentIndex(0);
//           },
//         ),
//         title: const Text(
//           'Favorite Cars',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 24,
//           ),
//         ),
//       ),
//       body: favoriteCars.isEmpty
//           ? const Center(
//               child: Padding(
//                 padding: EdgeInsets.all(40.0),
//                 child: Text(
//                   'No favorites yet.',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(fontSize: 16, color: Colors.grey),
//                 ),
//               ),
//             )
//           : ListView.builder(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//               itemCount: favoriteCars.length,
//               itemBuilder: (context, index) {
//                 final car = favoriteCars[index];
//                 return Align(
//                   alignment: Alignment.center,
//                   child: Padding(
//                     padding: const EdgeInsets.only(bottom: 20.0),
//                     child: CarCard(carData: car, isListViewItem: false),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/features/auth/presentation/providers/car_provider.dart';
import '/features/auth/presentation/widgets/car_card.dart';
import '/features/auth/presentation/theme/color.dart'; // <-- Import your shared color constants

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteCars = context.watch<CarProvider>().favoriteCars;
    final carProvider = context.read<CarProvider>();

    return Scaffold(
      backgroundColor: creamLight,
      appBar: AppBar(
        toolbarHeight: 90,
        backgroundColor: burgundy,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: white),
          onPressed: () {
            carProvider.setCurrentIndex(0);
          },
        ),
        title: const Text(
          'Favorite Cars',
          style: TextStyle(
            color: white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        elevation: 0,
      ),
      body: favoriteCars.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(40.0),
                child: Text(
                  'No favorites yet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              itemCount: favoriteCars.length,
              itemBuilder: (context, index) {
                final car = favoriteCars[index];
                return Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: CarCard(carData: car, isListViewItem: false),
                  ),
                );
              },
            ),
    );
  }
}
