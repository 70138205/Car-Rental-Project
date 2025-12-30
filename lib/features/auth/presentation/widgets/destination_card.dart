// import 'package:flutter/material.dart';

// class DestinationCard extends StatelessWidget {
//   final String city;
//   final String imageAsset;

//   const DestinationCard({
//     super.key,
//     required this.city,
//     required this.imageAsset,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 105,
//       margin: const EdgeInsets.only(right: 15),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(15),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             spreadRadius: 2,
//             blurRadius: 5,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: <Widget>[
//           Expanded(
//             flex: 3,
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(15),
//                 ),
//                 image: DecorationImage(
//                   image: AssetImage(imageAsset),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: Padding(
//               padding: const EdgeInsets.only(left: 10.0, top: 5),
//               child: Text(
//                 city,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '/features/auth/presentation/theme/color.dart'; 
class DestinationCard extends StatelessWidget {
  final String city;
  final String imageAsset;

  const DestinationCard({
    super.key,
    required this.city,
    required this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 105,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: cream, 
        boxShadow: [
          BoxShadow(
            color: grey.withOpacity(0.15), 
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
                image: DecorationImage(
                  image: AssetImage(imageAsset),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.only(left: 10.0, top: 5),
              child: Text(
                city,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: black, 
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
