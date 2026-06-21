import 'package:alerts_map_uk/features/alerts_map/presentation/cubit/alerts_map_cubit.dart';
import 'package:alerts_map_uk/features/alerts_map/presentation/cubit/alerts_map_state.dart';
import 'package:alerts_map_uk/features/alerts_map/presentation/widgets/card_alert_widgets.dart';
import 'package:alerts_map_uk/features/alerts_map/presentation/widgets/map_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class MapAlertsScreen extends StatefulWidget {
  const MapAlertsScreen({super.key});

  @override
  State<MapAlertsScreen> createState() => _MapAlertsScreenState();
}

class _MapAlertsScreenState extends State<MapAlertsScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AlertsMapCubit, AlertsMapState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              'Alerts Map',
              style: GoogleFonts.kameron(
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
            backgroundColor: const Color.fromRGBO(170, 219, 247, 1),
            actions: [
              IconButton(
                onPressed: state.isLoading
                    ? null
                    : () {
                        context.read<AlertsMapCubit>().refresh();
                      },
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                colors: [
                  Color.fromRGBO(125, 200, 242, 1),
                  Color.fromRGBO(170, 219, 247, 1),
                ],
              ),
            ),
            child: Stack(
              children: [
                SafeArea(
                  child: Column(
                    children: [
                      BaseMap(activeRegions: state.activeRegions),

                      Expanded(
                        child: ListView.builder(
                          itemCount: state.alerts.length,
                          itemBuilder: (context, index) {
                            final el = state.alerts[index];
                            return Padding(
                              padding: const EdgeInsets.only(
                                top: 16,
                                left: 16,
                                right: 16,
                              ),
                              child: AlertCard(
                                title: el.region.title,
                                startedAt: el.startedAt,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                if (state.isLoading)
                  ColoredBox(
                    color: Colors.black26,
                    child: const Center(
                      child: CircularProgressIndicator(color: Colors.white),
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
