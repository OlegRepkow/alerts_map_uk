import 'package:alerts_map_uk/features/alerts_map/presentation/cubit/alerts_map_state.dart';
import 'package:alerts_map_uk/features/alerts_map/repositories/alerts_map_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AlertsMapCubit extends Cubit<AlertsMapState> {
  AlertsMapCubit(this._repository) : super(const AlertsMapState());

  final AlertsMapRepository _repository;

  Future<void> loadActiveAlerts() async {
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
      ),
    );

    try {
      final alerts = await _repository.getActiveAlerts();

      emit(
        state.copyWith(
          alerts: alerts,
          isLoading: false,
          errorMessage: null,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Не вдалося завантажити карту тривог',
        ),
      );
    }
  }

  Future<void> refresh() async {
    await loadActiveAlerts();
  }
}
