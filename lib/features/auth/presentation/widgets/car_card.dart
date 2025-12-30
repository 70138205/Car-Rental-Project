// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '/features/auth/data/models/car.dart';
// import '../providers/car_provider.dart';

// class CarCard extends StatelessWidget {
//   final Car carData;
//   final bool isListViewItem;

//   const CarCard({
//     super.key,
//     required this.carData,
//     this.isListViewItem = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final carProvider = Provider.of<CarProvider>(context);
//     final double horizontalWidth = MediaQuery.of(context).size.width * 0.85;
//     final double verticalWidth = MediaQuery.of(context).size.width;
//     final double cardAspectRatio = isListViewItem ? 2.5 : 1.5;

//     return SizedBox(
//       width: isListViewItem ? verticalWidth : horizontalWidth,
//       child: Card(
//         margin: isListViewItem ? EdgeInsets.zero : null,
//         elevation: 10,
//         shadowColor: Colors.black.withOpacity(0.15),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20.0),
//         ),
//         child: AspectRatio(
//           aspectRatio: cardAspectRatio,
//           child: Column(
//             children: <Widget>[
//               Expanded(
//                 flex: isListViewItem ? 2 : 3,
//                 child: Stack(
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.vertical(
//                           top: const Radius.circular(20.0),
//                           bottom: Radius.circular(isListViewItem ? 0 : 20.0),
//                         ),
//                         image: DecorationImage(
//                           image: AssetImage(carData.asset),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                     Positioned(
//                       top: 15,
//                       right: 15,
//                       child: GestureDetector(
//                         onTap: () {
//                           carProvider.toggleFavorite(carData);
//                         },
//                         child: Container(
//                           padding: const EdgeInsets.all(7),
//                           decoration: BoxDecoration(
//                             color: Colors.white.withOpacity(0.2),
//                             shape: BoxShape.circle,
//                           ),
//                           child: Icon(
//                             Icons.favorite,
//                             color: carData.isFavorite
//                                 ? Colors.red
//                                 : Colors.white,
//                             size: 22,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 flex: 1,
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: <Widget>[
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: <Widget>[
//                           Text(
//                             carData.name,
//                             style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(height: 2),
//                           Row(
//                             children: <Widget>[
//                               const Icon(
//                                 Icons.star,
//                                 color: Colors.amber,
//                                 size: 16,
//                               ),
//                               const SizedBox(width: 4),
//                               Text(
//                                 '${carData.rating} (100 review)',
//                                 style: const TextStyle(
//                                   color: Colors.grey,
//                                   fontSize: 13,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       Text(
//                         '\$120 /Per day',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Theme.of(context).primaryColor,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/features/auth/data/models/car.dart';
import '../providers/car_provider.dart';
import '/features/auth/presentation/theme/color.dart'; 

class CarCard extends StatelessWidget {
  final Car carData;
  final bool isListViewItem;

  const CarCard({
    super.key,
    required this.carData,
    this.isListViewItem = false,
  });

  @override
  Widget build(BuildContext context) {
    final carProvider = Provider.of<CarProvider>(context);
    final double horizontalWidth = MediaQuery.of(context).size.width * 0.85;
    final double verticalWidth = MediaQuery.of(context).size.width;
    final double cardAspectRatio = isListViewItem ? 2.5 : 1.5;

    return SizedBox(
      width: isListViewItem ? verticalWidth : horizontalWidth,
      child: Card(
        margin: isListViewItem ? EdgeInsets.zero : null,
        elevation: 10,
        shadowColor: black.withOpacity(0.15), 
        color: cream, 
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: AspectRatio(
          aspectRatio: cardAspectRatio,
          child: Column(
            children: <Widget>[
              Expanded(
                flex: isListViewItem ? 2 : 3,
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          top: const Radius.circular(20.0),
                          bottom: Radius.circular(isListViewItem ? 0 : 20.0),
                        ),
                        image: DecorationImage(
                          image: AssetImage(carData.asset),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 15,
                      right: 15,
                      child: GestureDetector(
                        onTap: () => carProvider.toggleFavorite(carData),
                        child: Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: black.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.favorite,
                            color: carData.isFavorite
                                ? errorRed 
                                : cream, 
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // --- Details Section ---
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            carData.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: black, 
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: <Widget>[
                              const Icon(
                                Icons.star,
                                color: accentGold,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${carData.rating} (100 review)',
                                style: TextStyle(
                                  color: black.withOpacity(
                                    0.6,
                                  ), 
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        '\$120 /Per day',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color:
                              burgundy, 
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
