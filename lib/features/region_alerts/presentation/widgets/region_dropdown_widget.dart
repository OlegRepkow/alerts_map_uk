import 'package:alerts_map_uk/features/region_alerts/domain/region_list.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RegionDropdown extends StatelessWidget {
  const RegionDropdown({
    required this.selectedRegion,
    required this.onSelected,
    super.key,
  });

  final Region? selectedRegion;
  final ValueChanged<Region> onSelected;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
    );

    return DropdownMenu<Region>(
      width: MediaQuery.of(context).size.width - 32,
      enableFilter: true,
      enableSearch: true,
      requestFocusOnTap: true,
      hintText: 'Оберіть місто або регіон',
      leadingIcon: const Icon(
        Icons.search,
        color: Color(0xFF8BB8D6),
      ),
      textStyle: GoogleFonts.kameron(
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
      ),
      initialSelection: selectedRegion,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.7),
        border: border,
        enabledBorder: border.copyWith(
          borderSide: BorderSide(
            color: Colors.white.withValues(alpha: 0.8),
          ),
        ),
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: Colors.white),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: GoogleFonts.kameron(
          textStyle: TextStyle(
            color: Colors.black.withValues(alpha: 0.4),
            fontSize: 14,
          ),
        ),
      ),
      menuStyle: MenuStyle(
        backgroundColor: const WidgetStatePropertyAll(Colors.white),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        elevation: const WidgetStatePropertyAll(8),
        maximumSize: const WidgetStatePropertyAll(
          Size(double.infinity, 300),
        ),
      ),
      dropdownMenuEntries: Region.values.map((region) {
        return DropdownMenuEntry<Region>(
          value: region,
          label: region.label,
          style: const ButtonStyle(
            padding: WidgetStatePropertyAll(
              EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),
            ),
          ),
        );
      }).toList(),
      onSelected: (region) {
        if (region == null) return;
        onSelected(region);
      },
    );
  }
}
