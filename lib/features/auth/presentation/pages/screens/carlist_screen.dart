
// import 'package:flutter/material.dart';
// import 'car_detail_screen.dart'; // ✅ Import Detail Screen

// class CarListScreen extends StatefulWidget {
//   const CarListScreen({Key? key}) : super(key: key);

//   @override
//   State<CarListScreen> createState() => _CarListScreenState();
// }

// class _CarListScreenState extends State<CarListScreen> {
//   static const Color primaryBlue = Color(0xFF1976D2);

//   int _selectedIndex = 0;
//   String _searchQuery = '';

//   final List<Map<String, dynamic>> carTypes = const [
//     {'name': 'Hatchback', 'imageAsset': 'assets/images/hatchback_car.jpg'},
//     {'name': 'Sedan', 'imageAsset': 'assets/images/sedan_car.png'},
//     {'name': 'SUV', 'imageAsset': 'assets/images/suv_car.png'},
//     {'name': 'Sport', 'imageAsset': 'assets/images/sport_car.png'},
//   ];

//   final List<Map<String, dynamic>> carList = const [
//     {
//       'brand': 'Wolfswagen',
//       'model': 'Tauran 2024',
//       'price': '₹5.49 - ₹8.85 LAKH',
//       'imageAsset': 'assets/images/volkswagen_tauran.png',
//     },
//     {
//       'brand': 'Dacia',
//       'model': 'Ignis 2024',
//       'price': '₹4.99 - ₹8.85 LAKH',
//       'imageAsset': 'assets/images/dacia_ignis.png',
//     },
//     {
//       'brand': 'Honda',
//       'model': 'GT Turbo 2024',
//       'price': '₹5.49 - ₹8.85 LAKH',
//       'imageAsset': 'assets/images/honda_gt.png',
//     },
//     {
//       'brand': 'Audi',
//       'model': 'A4 Sport 2024',
//       'price': '₹7.99 - ₹12.50 LAKH',
//       'imageAsset': 'assets/images/orange_audi.png',
//     },
//   ];

//   List<Map<String, dynamic>> get _filteredCarList {
//     if (_searchQuery.isEmpty) return carList;
//     return carList.where((car) {
//       final query = _searchQuery.toLowerCase();
//       final brand = car['brand'].toLowerCase();
//       final model = car['model'].toLowerCase();
//       return brand.contains(query) || model.contains(query);
//     }).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     const double headerHeight = 220;

//     return Scaffold(
//       backgroundColor: primaryBlue,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             _buildBlueHeaderBackground(headerHeight),

//             Column(
//               children: [
//                 _buildUserHeader(),
//                 Expanded(
//                   child: Container(
//                     decoration: const BoxDecoration(color: Colors.white),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         _buildSearchBar(),
//                         _buildCarTypeFilter(),
//                         const SizedBox(height: 15),
//                         Expanded(child: _buildCarList()),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             Positioned(
//               bottom: 20,
//               right: 20,
//               child: FloatingActionButton(
//                 onPressed: () {},
//                 backgroundColor: primaryBlue,
//                 shape: const CircleBorder(),
//                 elevation: 6,
//                 child: const Icon(Icons.phone, color: Colors.white, size: 24),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildBlueHeaderBackground(double height) {
//     return Container(
//       height: height,
//       decoration: const BoxDecoration(
//         color: primaryBlue,
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(50),
//           bottomRight: Radius.circular(50),
//         ),
//       ),
//     );
//   }

//   Widget _buildUserHeader() {
//     return const Padding(
//       padding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 5.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             'Johana Lee',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//               color: Colors.white,
//             ),
//           ),
//           CircleAvatar(
//             radius: 18,
//             backgroundColor: Colors.white,
//             child: Icon(Icons.person, color: primaryBlue, size: 24),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSearchBar() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(15),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 10,
//               offset: const Offset(0, 5),
//             ),
//           ],
//         ),
//         child: TextFormField(
//           onChanged: (value) {
//             setState(() => _searchQuery = value);
//           },
//           decoration: const InputDecoration(
//             hintText: 'GET YOUR CAR DETAILS HERE',
//             hintStyle: TextStyle(
//               color: Colors.grey,
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//             ),
//             border: InputBorder.none,
//             contentPadding: EdgeInsets.symmetric(vertical: 12),
//             prefixIcon: Icon(Icons.search, color: Colors.grey),
//           ),
//           style: const TextStyle(color: Colors.black),
//         ),
//       ),
//     );
//   }

//   Widget _buildCarTypeFilter() {
//     const double horizontalPadding = 20;
//     const double buttonMarginRight = 12;
//     const double buttonWidth = 80;
//     const double dotSize = 6;

//     const double initialDotPadding = buttonWidth / 2 - dotSize / 2;
//     const double dotSpacing = buttonWidth + buttonMarginRight;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(
//           height: 80,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
//             itemCount: carTypes.length,
//             itemBuilder: (context, index) {
//               return Padding(
//                 padding: EdgeInsets.only(
//                   right: index == carTypes.length - 1 ? 0 : buttonMarginRight,
//                 ),
//                 child: GestureDetector(
//                   onTap: () => setState(() => _selectedIndex = index),
//                   child: _buildCarTypeButton(
//                     carTypes[index],
//                     index == _selectedIndex,
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//         Padding(
//           padding: EdgeInsets.only(top: 5.0, left: horizontalPadding),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: List.generate(
//               carTypes.length,
//               (index) => Padding(
//                 padding: EdgeInsets.only(
//                   left: index == 0 ? initialDotPadding : dotSpacing,
//                 ),
//                 child: Container(
//                   width: dotSize,
//                   height: dotSize,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: index == _selectedIndex
//                         ? primaryBlue
//                         : Colors.grey.shade300,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildCarTypeButton(Map<String, dynamic> type, bool isSelected) {
//     return Container(
//       width: 80,
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       decoration: BoxDecoration(
//         color: isSelected ? primaryBlue : Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(
//           color: isSelected ? primaryBlue : Colors.grey.shade300,
//           width: 1,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: isSelected
//                 ? primaryBlue.withOpacity(0.3)
//                 : Colors.black.withOpacity(0.05),
//             blurRadius: 5,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(
//             type['imageAsset'],
//             height: 25,
//             color: isSelected ? Colors.white : Colors.black,
//           ),
//           const SizedBox(height: 5),
//           Text(
//             type['name'],
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: isSelected ? Colors.white : Colors.black,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCarList() {
//     final listToShow = _filteredCarList;

//     if (listToShow.isEmpty) {
//       return Center(
//         child: Text(
//           'No cars found for "$_searchQuery"',
//           style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
//         ),
//       );
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.only(top: 10, bottom: 80),
//       itemCount: listToShow.length,
//       itemBuilder: (context, index) {
//         bool isTextOnLeft = index % 2 == 0;
//         return _buildCarListItem(listToShow[index], isTextOnLeft);
//       },
//     );
//   }

//   Widget _buildCarListItem(Map<String, dynamic> car, bool isTextOnLeft) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => CarDetailScreen(
//             ),
//           ),
//         );
//       },
//       child: Container(
//         height: 120,
//         margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
//         decoration: BoxDecoration(
//           color: primaryBlue,
//           borderRadius: BorderRadius.circular(15),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.15),
//               blurRadius: 15,
//               offset: const Offset(0, 8),
//             ),
//           ],
//         ),
//         child: Stack(
//           alignment: isTextOnLeft
//               ? Alignment.centerLeft
//               : Alignment.centerRight,
//           children: [
//             Positioned(
//               right: isTextOnLeft ? -60 : null,
//               left: isTextOnLeft ? null : -60,
//               top: 0,
//               bottom: 0,
//               child: Image.asset(
//                 car['imageAsset'],
//                 width: 280,
//                 height: 120,
//                 fit: BoxFit.fitHeight,
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(
//                 left: isTextOnLeft ? 20.0 : 0,
//                 right: isTextOnLeft ? 0 : 20.0,
//               ),
//               child: SizedBox(
//                 width: 150,
//                 child: Column(
//                   crossAxisAlignment: isTextOnLeft
//                       ? CrossAxisAlignment.start
//                       : CrossAxisAlignment.end,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       car['brand'],
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 22,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     Text(
//                       car['model'],
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.7),
//                         fontSize: 16,
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     Text(
//                       car['price'],
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 14,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'car_detail_screen.dart';
import '/features/auth/presentation/theme/color.dart';  // ✅ Use your shared color file

class CarListScreen extends StatefulWidget {
  const CarListScreen({Key? key}) : super(key: key);

  @override
  State<CarListScreen> createState() => _CarListScreenState();
}

class _CarListScreenState extends State<CarListScreen> {
  int _selectedIndex = 0;
  String _searchQuery = '';

  final List<Map<String, dynamic>> carTypes = const [
    {'name': 'Hatchback', 'imageAsset': 'assets/images/hatchback_car.jpg'},
    {'name': 'Sedan', 'imageAsset': 'assets/images/sedan_car.png'},
    {'name': 'SUV', 'imageAsset': 'assets/images/suv_car.png'},
    {'name': 'Sport', 'imageAsset': 'assets/images/sport_car.png'},
  ];

  final List<Map<String, dynamic>> carList = const [
    {
      'brand': 'Wolfswagen',
      'model': 'Tauran 2024',
      'price': '₹5.49 - ₹8.85 LAKH',
      'imageAsset': 'assets/images/volkswagen_tauran.png',
    },
    {
      'brand': 'Dacia',
      'model': 'Ignis 2024',
      'price': '₹4.99 - ₹8.85 LAKH',
      'imageAsset': 'assets/images/dacia_ignis.png',
    },
    {
      'brand': 'Honda',
      'model': 'GT Turbo 2024',
      'price': '₹5.49 - ₹8.85 LAKH',
      'imageAsset': 'assets/images/honda_gt.png',
    },
    {
      'brand': 'Audi',
      'model': 'A4 Sport 2024',
      'price': '₹7.99 - ₹12.50 LAKH',
      'imageAsset': 'assets/images/orange_audi.png',
    },
  ];

  List<Map<String, dynamic>> get _filteredCarList {
    if (_searchQuery.isEmpty) return carList;
    return carList.where((car) {
      final query = _searchQuery.toLowerCase();
      return car['brand'].toLowerCase().contains(query) ||
          car['model'].toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    const double headerHeight = 220;

    return Scaffold(
      backgroundColor: burgundy,
      body: SafeArea(
        child: Stack(
          children: [
            _buildHeaderBackground(headerHeight),
            Column(
              children: [
                _buildUserHeader(),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: cream),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSearchBar(),
                        _buildCarTypeFilter(),
                        const SizedBox(height: 15),
                        Expanded(child: _buildCarList()),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 20,
              right: 20,
              child: FloatingActionButton(
                onPressed: () {},
                backgroundColor: burgundy,
                shape: const CircleBorder(),
                elevation: 6,
                child: const Icon(Icons.phone, color: white, size: 24),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderBackground(double height) {
    return Container(
      height: height,
      decoration: const BoxDecoration(
        color: burgundy,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(50),
          bottomRight: Radius.circular(50),
        ),
      ),
    );
  }

  Widget _buildUserHeader() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 10, 20, 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Johana Lee',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: white,
            ),
          ),
          CircleAvatar(
            radius: 18,
            backgroundColor: white,
            child: Icon(Icons.person, color: burgundy, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: TextFormField(
          onChanged: (value) => setState(() => _searchQuery = value),
          decoration: const InputDecoration(
            hintText: 'GET YOUR CAR DETAILS HERE',
            hintStyle: TextStyle(
              color: grey,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            border: InputBorder.none,
            prefixIcon: Icon(Icons.search, color: grey),
          ),
          style: const TextStyle(color: black),
        ),
      ),
    );
  }

  Widget _buildCarTypeFilter() {
    const double horizontalPadding = 20;
    const double buttonMarginRight = 12;
    const double buttonWidth = 80;
    const double dotSize = 6;

    const double initialDotPadding = buttonWidth / 2 - dotSize / 2;
    const double dotSpacing = buttonWidth + buttonMarginRight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
            itemCount: carTypes.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(
                  right: index == carTypes.length - 1 ? 0 : buttonMarginRight,
                ),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  child: _buildCarTypeButton(
                    carTypes[index],
                    index == _selectedIndex,
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 5, left: horizontalPadding),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              carTypes.length,
              (index) => Padding(
                padding: EdgeInsets.only(
                  left: index == 0 ? initialDotPadding : dotSpacing,
                ),
                child: Container(
                  width: dotSize,
                  height: dotSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == _selectedIndex
                        ? burgundy
                        : grey.withOpacity(0.3),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCarTypeButton(Map<String, dynamic> type, bool isSelected) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? burgundy : white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSelected ? burgundy : grey.withOpacity(0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? burgundy.withOpacity(0.3)
                : black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            type['imageAsset'],
            height: 25,
            color: isSelected ? white : black,
          ),
          const SizedBox(height: 5),
          Text(
            type['name'],
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isSelected ? white : black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarList() {
    final listToShow = _filteredCarList;
    if (listToShow.isEmpty) {
      return Center(
        child: Text(
          'No cars found for "$_searchQuery"',
          style: TextStyle(fontSize: 16, color: grey.withOpacity(0.7)),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 10, bottom: 80),
      itemCount: listToShow.length,
      itemBuilder: (context, index) {
        bool isTextOnLeft = index % 2 == 0;
        return _buildCarListItem(listToShow[index], isTextOnLeft);
      },
    );
  }

  Widget _buildCarListItem(Map<String, dynamic> car, bool isTextOnLeft) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const CarDetailScreen()),
      ),
      child: Container(
        height: 120,
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: burgundy,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: black.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          alignment: isTextOnLeft
              ? Alignment.centerLeft
              : Alignment.centerRight,
          children: [
            Positioned(
              right: isTextOnLeft ? -60 : null,
              left: isTextOnLeft ? null : -60,
              top: 0,
              bottom: 0,
              child: Image.asset(
                car['imageAsset'],
                width: 280,
                height: 120,
                fit: BoxFit.fitHeight,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: isTextOnLeft ? 20 : 0,
                right: isTextOnLeft ? 0 : 20,
              ),
              child: SizedBox(
                width: 150,
                child: Column(
                  crossAxisAlignment: isTextOnLeft
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      car['brand'],
                      style: const TextStyle(
                        color: white,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      car['model'],
                      style: TextStyle(
                        color: white.withOpacity(0.7),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      car['price'],
                      style: const TextStyle(
                        color: white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
