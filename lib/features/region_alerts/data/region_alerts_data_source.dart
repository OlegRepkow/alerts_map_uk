import 'package:alerts_map_uk/core/network/dio.dart';
import 'package:alerts_map_uk/features/region_alerts/domain/alert_status.dart';

class RegionAlertsDataSource {
  Future<AlertStatus> getAlertStatus(int regionUid) async {
    final response = await DioClient.dio.get<String>(
      'iot/active_air_raid_alerts/$regionUid.json',
    );

    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    return AlertStatus.fromApi(response.data.toString());
  }
}
