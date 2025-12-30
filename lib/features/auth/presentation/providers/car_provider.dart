import 'package:flutter/foundation.dart';
import '/features/auth/data/models/car.dart';

class CarProvider with ChangeNotifier {
  final List<Car> _allCars = [
    Car(
      name: 'Mustang gt',
      asset: 'assets/images/mustang.jpg',
      rating: '4.8',
      isFavorite: true,
    ),
    Car(
      name: 'Challenger',
      asset: 'assets/images/challenger.jpg',
      rating: '4.5',
    ),
    Car(name: 'Camaro SS', asset: 'assets/images/camaro.jpg', rating: '4.7'),
    Car(
      name: 'Corvette Z06',
      asset: 'assets/images/corvetteo.jpg',
      rating: '4.9',
    ),
  ];

  List<Car> _filteredCars = [];
  int _currentIndex = 0;

  CarProvider() {
    _filteredCars = _allCars;
  }

  List<Car> get filteredCars => _filteredCars;
  List<Car> get favoriteCars =>
      _allCars.where((car) => car.isFavorite).toList();
  int get currentIndex => _currentIndex;

  void searchCars(String query) {
    if (query.isEmpty) {
      _filteredCars = _allCars;
    } else {
      _filteredCars = _allCars
          .where((car) => car.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void toggleFavorite(Car car) {
    final index = _allCars.indexOf(car);
    if (index != -1) {
      _allCars[index].isFavorite = !_allCars[index].isFavorite;
    }
    notifyListeners();
  }

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}
