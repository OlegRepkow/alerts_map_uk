import 'package:shared_preferences/shared_preferences.dart';

class RegionAlertsLocalDataSource {
  static const String _regionUid = 'regionUid';

  Future<void> saveRegionUid(int uid) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_regionUid, uid);
  }

  Future<int?> getRegionUid() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_regionUid);
  }
}
