import 'package:flutter/material.dart';
import '/features/auth/presentation/widgets/searcbar_widget.dart';
import '/features/auth/presentation/widgets/horizontalcar_list.dart';
import '/features/auth/presentation/widgets/topblue_scction.dart';
import '/features/auth/presentation/widgets/brand_section.dart';
import '/features/auth/presentation/widgets/destination_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const double horizontalPadding = 20.0;
    const double topBlueSectionHeight = 140.0;
    const double searchBarHeight = 60.0;

    return Stack(
      children: <Widget>[
        SingleChildScrollView(
          padding: const EdgeInsets.only(
            top: topBlueSectionHeight + searchBarHeight / 2,
          ),
          clipBehavior: Clip.none,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 25),
              const HorizontalCarList(),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const <Widget>[
                    SizedBox(height: 30),
                    BrandsSection(),
                    SizedBox(height: 30),
                    DestinationsSection(),
                    SizedBox(height: 20),
                    SizedBox(height: 80),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: TopBurgundySection(height: topBlueSectionHeight),
        ),
        const Positioned(
          top: topBlueSectionHeight - searchBarHeight / 2,
          left: horizontalPadding,
          right: horizontalPadding,
          child: SearchBarWidget(),
        ),
      ],
    );
  }
}
