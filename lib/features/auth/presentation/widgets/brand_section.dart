// import 'package:flutter/material.dart';

// class BrandsSection extends StatelessWidget {
//   const BrandsSection({super.key});

//   final List<Map<String, String>> brands = const [
//     {'name': 'Mercedes', 'asset': 'assets/images/mercedes.png'},
//     {'name': 'BMW', 'asset': 'assets/images/bmw.png'},
//     {'name': 'Renault', 'asset': 'assets/images/renault.png'},
//     {'name': 'Porsche', 'asset': 'assets/images/porsche.png'},
//     {'name': 'Ferrari', 'asset': 'assets/images/ferrari.png'},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: <Widget>[
//         _buildTitleRow(context, 'Top Brands'),
//         const SizedBox(height: 15),
//         SizedBox(
//           height: 80,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: brands.length,
//             itemBuilder: (context, index) {
//               return _buildBrandItem(brands[index]);
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildBrandItem(Map<String, String> brand) {
//     return Container(
//       margin: const EdgeInsets.only(right: 12),
//       width: 70,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         border: Border.all(color: Colors.grey.shade100, width: 1),
//       ),
//       child: Center(child: Image.asset(brand['asset']!, height: 40)),
//     );
//   }

//   Widget _buildTitleRow(BuildContext context, String title) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: <Widget>[
//         Text(
//           title,
//           style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         ),
//         GestureDetector(
//           onTap: () {},
//           child: Text(
//             'View all',
//             style: TextStyle(
//               color: Theme.of(context).primaryColor,
//               fontSize: 15,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import '/features/auth/presentation/theme/color.dart'; 

class BrandsSection extends StatelessWidget {
  const BrandsSection({super.key});

  final List<Map<String, String>> brands = const [
    {'name': 'Mercedes', 'asset': 'assets/images/mercedes.png'},
    {'name': 'BMW', 'asset': 'assets/images/bmw.png'},
    {'name': 'Renault', 'asset': 'assets/images/renault.png'},
    {'name': 'Porsche', 'asset': 'assets/images/porsche.png'},
    {'name': 'Ferrari', 'asset': 'assets/images/ferrari.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _buildTitleRow(context, 'Top Brands'),
        const SizedBox(height: 15),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: brands.length,
            itemBuilder: (context, index) {
              return _buildBrandItem(context, brands[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBrandItem(BuildContext context, Map<String, String> brand) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      width: 70,
      decoration: BoxDecoration(
        color: cream, 
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: grey.withOpacity(0.3),
          width: 1,
        ), // ✅ Soft border tone
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Image.asset(brand['asset']!, height: 40, fit: BoxFit.contain),
      ),
    );
  }

  Widget _buildTitleRow(BuildContext context, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: black, 
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: Text(
            'View all',
            style: TextStyle(
              color: Theme.of(context).primaryColor, 
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
