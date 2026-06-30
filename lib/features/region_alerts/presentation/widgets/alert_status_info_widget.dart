import 'package:alerts_map_uk/features/region_alerts/domain/alert_status.dart';
import 'package:alerts_map_uk/features/region_alerts/presentation/extensions/alert_status_ext.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AlertStatusInfo extends StatelessWidget {
  const AlertStatusInfo({required this.status, super.key});

  final AlertStatus? status;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 24,
        children: [
          Image.asset(
            status.iconPath,
            width: 110,
            height: 110,
          ),
          if (status.message != null)
            Text(
              status.message!,
              textAlign: TextAlign.center,
              style: GoogleFonts.kameron(
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
