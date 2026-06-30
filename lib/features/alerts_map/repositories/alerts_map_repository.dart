import 'package:alerts_map_uk/features/alerts_map/data/alerts_map_data_source.dart';
import 'package:alerts_map_uk/features/alerts_map/domain/alerts_map_entity.dart';
import 'package:alerts_map_uk/features/alerts_map/domain/map_uk.dart';

class AlertsMapRepository {
  AlertsMapRepository(this._api);

  final MapAlertsDataSource _api;

  Future<List<ActiveAlertEntity>> getActiveAlerts() async {
    final dtos = await _api.getActiveAlerts();
    final alerts = <ActiveAlertEntity>[];

    for (final dto in dtos) {
      final region = MapUk.fromUid(dto.locationOblast);

      if (region != null) {
        final alert = alerts.any(
          (el) => el.region == region,
        );

        if (!alert) {
          alerts.add(
            ActiveAlertEntity(
              region: region,
              startedAt: DateTime.parse(dto.startedAt),
              locationUid: dto.locationUid,
            ),
          );
        }
      }
    }

    return alerts;
  }
}
