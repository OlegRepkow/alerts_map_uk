import 'package:alerts_map_uk/features/alerts_map/domain/map_uk.dart';
import 'package:flutter/material.dart';

class BaseMap extends StatelessWidget {
  const BaseMap({
    required this.activeRegions,
    super.key,
  });

  final Set<MapUk> activeRegions;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Image.asset(
          'assets/map/1Map.png',
          fit: BoxFit.contain,
        ),

        ...activeRegions.map(
          (region) => Image.asset(
            region.overlayPath,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}
