import 'package:alerts_map_uk/features/region_alerts/presentation/cubit/region_alerts_cubit.dart';
import 'package:alerts_map_uk/features/region_alerts/presentation/cubit/region_alerts_state.dart';
import 'package:alerts_map_uk/features/region_alerts/presentation/extensions/alert_status_ext.dart';
import 'package:alerts_map_uk/features/region_alerts/presentation/widgets/alert_status_info_widget.dart';
import 'package:alerts_map_uk/features/region_alerts/presentation/widgets/region_dropdown_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class RegionAlertsScreen extends StatefulWidget {
  const RegionAlertsScreen({super.key});

  @override
  State<RegionAlertsScreen> createState() => _RegionAlertsScreenState();
}

class _RegionAlertsScreenState extends State<RegionAlertsScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegionAlertsCubit, RegionAlertsState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              'Region Alerts',
              style: GoogleFonts.kameron(
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: state.selectedRegion == null || state.isLoading
                    ? null
                    : () => context.read<RegionAlertsCubit>().refresh(),
                icon: const Icon(Icons.refresh),
              ),
            ],
            backgroundColor: state.alertStatus.appBarColor,
          ),
          body: AnimatedContainer(
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: state.alertStatus.backgroundColor,
            ),
            child: Stack(
              children: [
                Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(seconds: 1),
                    switchInCurve: Curves.easeInOut,
                    switchOutCurve: Curves.easeInOut,
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(
                          scale: animation,
                          child: child,
                        ),
                      );
                    },
                    child: AlertStatusInfo(
                      status: state.alertStatus,
                      key: ValueKey(state.alertStatus),
                    ),
                  ),
                ),

                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 24,
                    ),
                    child: RegionDropdown(
                      selectedRegion: state.selectedRegion,
                      onSelected: (region) {
                        context.read<RegionAlertsCubit>().selectRegion(region);
                      },
                    ),
                  ),
                ),

                if (state.isLoading)
                  const Center(
                    child: CircularProgressIndicator(
                      color: Colors.white,
                    ),
                  ),

                if (!state.isLoading && state.errorMessage != null)
                  Center(
                    child: Text(
                      state.errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
