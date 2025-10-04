import 'package:flutter/material.dart';

class NavItem {
  final String iconPath;
  final String label;

  const NavItem({required this.iconPath, required this.label});
}

class BottomNavBar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const BottomNavBar({
    Key? key,
    required this.selectedIndex,
    required this.onItemTapped,
  }) : super(key: key);

  static const Map<int, NavItem> navItems = {
    0: NavItem(iconPath: 'assets/icons/btm_nvgtn/home.png', label: 'Home'),
    1: NavItem(
      iconPath: 'assets/icons/btm_nvgtn/calendar.png',
      label: 'Calendar',
    ),
    2: NavItem(
      iconPath: 'assets/icons/btm_nvgtn/play_button.png',
      label: 'Start',
    ),
    3: NavItem(iconPath: 'assets/icons/btm_nvgtn/call_log.png', label: 'Calls'),
    4: NavItem(iconPath: 'assets/icons/btm_nvgtn/person.png', label: 'Profile'),
  };

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              BottomNavBar.navItems.length,
              (index) => _buildNavItem(
                context,
                item: BottomNavBar.navItems[index]!,
                index: index,
                width: width,
                isCenter: index == 2, // Center item (play button)
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required NavItem item,
    required int index,
    required double width,
    bool isCenter = false,
  }) {
    final isSelected = widget.selectedIndex == index;

    if (isCenter) {
      return InkWell(
        onTap: () => widget.onItemTapped(index),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: width * 0.14,
          height: width * 0.14,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Image.asset(
              item.iconPath,
              width: width * 0.08,
              height: width * 0.08,
              color: Colors.white,
            ),
          ),
        ),
      );
    }

    return InkWell(
      onTap: () => widget.onItemTapped(index),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(
          item.iconPath,
          width: width * 0.06,
          height: width * 0.06,
          color: isSelected ? Colors.blue : Colors.black,
        ),
      ),
    );
  }
}
