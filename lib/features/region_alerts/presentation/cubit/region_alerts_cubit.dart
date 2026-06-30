import 'package:alerts_map_uk/features/region_alerts/domain/region_list.dart';
import 'package:alerts_map_uk/features/region_alerts/presentation/cubit/region_alerts_state.dart';
import 'package:alerts_map_uk/features/region_alerts/repositories/region_alerts_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegionAlertsCubit extends Cubit<RegionAlertsState> {
  RegionAlertsCubit(this._repository) : super(const RegionAlertsState());

  final RegionAlertsRepository _repository;

  Future<void> loadRegionFromLocal() async {
    try {
      final regionUid = await _repository.getRegionUid();

      if (regionUid == null) return;
      final region = _getRegionByUid(regionUid);
      if (region == null) return;
      await selectRegion(region);
    } catch (_) {}
  }

  Future<void> selectRegion(Region region) async {
    emit(
      state.copyWith(
        selectedRegion: region,
        isLoading: true,
        errorMessage: null,
      ),
    );

    try {
      await _repository.saveRegionUid(region.uid);
      final status = await _repository.getAlertStatus(region.uid);

      emit(
        state.copyWith(
          selectedRegion: region,
          alertStatus: status,
          isLoading: false,
          errorMessage: null,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          selectedRegion: region,
          isLoading: false,
          errorMessage: 'Не вдалося отримати статус тривоги',
        ),
      );
    }
  }

  Future<void> refresh() async {
    final region = state.selectedRegion;
    if (region == null) return;
    await selectRegion(region);
  }

  Region? _getRegionByUid(int uid) {
    for (final region in Region.values) {
      if (region.uid == uid) {
        return region;
      }
    }
    return null;
  }
}
