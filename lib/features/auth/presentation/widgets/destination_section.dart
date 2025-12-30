import 'package:flutter/material.dart';
import '../widgets/destination_card.dart';

class DestinationsSection extends StatelessWidget {
  const DestinationsSection({super.key});

  final List<Map<String, String>> destinations = const [
    {'city': 'Paris', 'asset': 'assets/images/paris.jpg'},
    {'city': 'London', 'asset': 'assets/images/london.jpg'},
    {'city': 'Dubai', 'asset': 'assets/images/dubai.jpg'},
    {'city': 'New York', 'asset': 'assets/images/newyork.city.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _buildTitleRow(context, 'By destination'),
        const SizedBox(height: 15),
        SizedBox(
          height: 155,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: destinations.length,
            itemBuilder: (context, index) {
              return DestinationCard(
                city: destinations[index]['city']!,
                imageAsset: destinations[index]['asset']!,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTitleRow(BuildContext context, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
