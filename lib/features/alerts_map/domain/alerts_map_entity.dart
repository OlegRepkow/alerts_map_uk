import 'package:alerts_map_uk/features/alerts_map/domain/map_uk.dart';

class ActiveAlertEntity {
  const ActiveAlertEntity({
    required this.region,
    required this.startedAt,
    required this.locationUid,
  });

  final MapUk region;
  final DateTime startedAt;
  final int locationUid;
}
