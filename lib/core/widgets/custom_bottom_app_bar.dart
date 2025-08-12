import 'package:flutter/material.dart';
import 'package:smartdry/core/widgets/bottom_navbar_item.dart';
import '../constants/dimensions.dart';

class CustomBottomAppBar extends StatelessWidget {
  const CustomBottomAppBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.itemKeys,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<GlobalKey>? itemKeys;

  @override
  Widget build(BuildContext context) {
    // width reserved for FAB notch (adjust if your FAB size differs)
    double fabGap = Dimensions.w64;

    Widget navButton(int idx, IconData icon, String label) {
      return Expanded(
        child: InkWell(
          onTap: () => onTap(idx),
          child: Center(
            child: SizedBox(
              key: (itemKeys != null && idx < itemKeys!.length) ? itemKeys![idx] : null,
              height: 65,
              width: 65,
              child: BottomNavbarItem(
                icon: icon,
                text: label,
                isActive: currentIndex == idx,
              ),
            ),
          ),
        ),
      );
    }

    return ClipRRect(
      clipBehavior: Clip.hardEdge,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(Dimensions.r20),
        topRight: Radius.circular(Dimensions.r20),
      ),
      child: BottomAppBar(
        height: Dimensions.h91,
        color: Colors.white,
        notchMargin: 8,
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navButton(0, Icons.home_outlined, "Home"),
            navButton(1, Icons.grid_view_outlined, "Rooms"),
            SizedBox(width: fabGap), // space for the FAB notch
            navButton(2, Icons.cast, "Devices"),
            navButton(3, Icons.settings, "Settings"),
          ],
        ),
      ),
    );
  }
}
