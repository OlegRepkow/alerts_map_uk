import 'package:alerts_map_uk/features/region_alerts/data/region_alerts_data_local.dart';
import 'package:alerts_map_uk/features/region_alerts/data/region_alerts_data_source.dart';
import 'package:alerts_map_uk/features/region_alerts/domain/alert_status.dart';

class RegionAlertsRepository {
  RegionAlertsRepository(this._api, this._local);

  final RegionAlertsDataSource _api;
  final RegionAlertsLocalDataSource _local;

  Future<AlertStatus> getAlertStatus(int regionUid) {
    return _api.getAlertStatus(regionUid);
  }

  Future<void> saveRegionUid(int uid) {
    return _local.saveRegionUid(uid);
  }

  Future<int?> getRegionUid() {
    return _local.getRegionUid();
  }
}
