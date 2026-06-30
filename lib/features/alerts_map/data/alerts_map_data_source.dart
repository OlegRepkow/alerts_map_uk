import 'package:alerts_map_uk/core/network/dio.dart';
import 'package:alerts_map_uk/features/alerts_map/data/alerts_map_dto.dart';

class MapAlertsDataSource {
  Future<List<AlertsMapDto>> getActiveAlerts() async {
    final response = await DioClient.dio.get<Map<String, dynamic>>(
      'alerts/active.json',
    );

    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final data = response.data;
    final alertsJson = data?['alerts'] as List<dynamic>? ?? [];

    return alertsJson
        .map(
          (json) => AlertsMapDto.fromJson(
            json as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}
