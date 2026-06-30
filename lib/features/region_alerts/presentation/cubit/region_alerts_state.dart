import 'package:alerts_map_uk/features/region_alerts/domain/alert_status.dart';
import 'package:alerts_map_uk/features/region_alerts/domain/region_list.dart';

class RegionAlertsState {
  const RegionAlertsState({
    this.selectedRegion,
    this.alertStatus,
    this.isLoading = false,
    this.errorMessage,
  });

  final Region? selectedRegion;
  final AlertStatus? alertStatus;
  final bool isLoading;
  final String? errorMessage;

  RegionAlertsState copyWith({
    Region? selectedRegion,
    AlertStatus? alertStatus,
    bool? isLoading,
    String? errorMessage,
  }) {
    return RegionAlertsState(
      selectedRegion: selectedRegion ?? this.selectedRegion,
      alertStatus: alertStatus ?? this.alertStatus,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
