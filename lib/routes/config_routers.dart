import 'package:alerts_map_uk/features/alerts_map/data/alerts_map_data_source.dart';
import 'package:alerts_map_uk/features/alerts_map/presentation/cubit/alerts_map_cubit.dart';
import 'package:alerts_map_uk/features/alerts_map/presentation/ui/alerts_map_screen.dart';
import 'package:alerts_map_uk/features/alerts_map/repositories/alerts_map_repository.dart';
import 'package:alerts_map_uk/features/home/presentation/ui/home_screen.dart';
import 'package:alerts_map_uk/features/region_alerts/data/region_alerts_data_local.dart';
import 'package:alerts_map_uk/features/region_alerts/data/region_alerts_data_source.dart';
import 'package:alerts_map_uk/features/region_alerts/presentation/cubit/region_alerts_cubit.dart';
import 'package:alerts_map_uk/features/region_alerts/presentation/ui/region_alerts_screen.dart';
import 'package:alerts_map_uk/features/region_alerts/repositories/region_alerts_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final configRouters = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => HomeScreen(),
      routes: [
        GoRoute(
          path: 'map',
          builder: (context, state) => BlocProvider(
            create: (context) =>
                AlertsMapCubit(AlertsMapRepository(MapAlertsDataSource()))
                  ..loadActiveAlerts(),
            child: MapAlertsScreen(),
          ),
        ),
        GoRoute(
          path: 'region',
          builder: (context, state) {
            return BlocProvider(
              create: (context) => RegionAlertsCubit(
                RegionAlertsRepository(
                  RegionAlertsDataSource(),
                  RegionAlertsLocalDataSource(),
                ),
              )..loadRegionFromLocal(),
              child: RegionAlertsScreen(),
            );
          },
        ),
      ],
    ),
  ],
);
