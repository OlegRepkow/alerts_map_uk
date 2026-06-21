import 'package:alerts_map_uk/features/alerts_map/domain/alerts_map_entity.dart';
import 'package:alerts_map_uk/features/alerts_map/domain/map_uk.dart';

class AlertsMapState {
  const AlertsMapState({
    this.alerts = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  final List<ActiveAlertEntity> alerts;
  final bool isLoading;
  final String? errorMessage;

  Set<MapUk> get activeRegions {
    return alerts.map((alert) => alert.region).toSet();
  }

  AlertsMapState copyWith({
    List<ActiveAlertEntity>? alerts,
    bool? isLoading,
    String? errorMessage,
  }) {
    return AlertsMapState(
      alerts: alerts ?? this.alerts,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
