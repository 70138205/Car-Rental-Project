// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/car_provider.dart';

// class SearchBarWidget extends StatelessWidget {
//   const SearchBarWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final carProvider = Provider.of<CarProvider>(context, listen: false);

//     return TextField(
//       onChanged: (query) {
//         carProvider.searchCars(query);
//       },
//       decoration: InputDecoration(
//         filled: true,
//         fillColor: Colors.white,
//         hintText: 'Search cars',
//         hintStyle: const TextStyle(
//           color: Colors.grey,
//           fontWeight: FontWeight.normal,
//         ),
//         prefixIcon: Icon(Icons.search, color: Theme.of(context).primaryColor),
//         contentPadding: const EdgeInsets.symmetric(vertical: 20),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(18.0),
//           borderSide: BorderSide.none,
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(18.0),
//           borderSide: BorderSide.none,
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(18.0),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/car_provider.dart';
import '/features/auth/presentation/theme/color.dart'; 

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final carProvider = Provider.of<CarProvider>(context, listen: false);

    return TextField(
      onChanged: (query) {
        carProvider.searchCars(query);
      },
      decoration: InputDecoration(
        filled: true,
        fillColor: cream, 
        hintText: 'Search cars',
        hintStyle: TextStyle(
          color: grey, 
          fontWeight: FontWeight.normal,
        ),
        prefixIcon: const Icon(
          Icons.search,
          color: burgundy, 
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18.0),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18.0),
          borderSide: BorderSide(
            color: burgundy, 
            width: 1.2,
          ),
        ),
      ),
    );
  }
}
