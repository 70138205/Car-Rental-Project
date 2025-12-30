import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/car_provider.dart';
import '../widgets/car_card.dart';
import '../pages/screens/carlist_screen.dart';

class HorizontalCarList extends StatelessWidget {
  const HorizontalCarList({super.key});

  @override
  Widget build(BuildContext context) {
    final cars = context.watch<CarProvider>().filteredCars;

    return SizedBox(
      height: 240,
      child: cars.isEmpty
          ? const Center(child: Text('No cars found.'))
          : ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: cars.length,
              padding: const EdgeInsets.only(left: 20),
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(
                    right: index == cars.length - 1 ? 20 : 15,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CarListScreen(),
                        ),
                      );
                    },
                    child: CarCard(carData: cars[index]),
                  ),
                );
              },
            ),
    );
  }
}
