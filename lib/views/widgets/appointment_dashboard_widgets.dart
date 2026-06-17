import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:appointment_booking/constants/all_colors.dart';

// ─────────────────────────────────────────────────────────────────────────────
// LocationFilterDelegate — scrollable horizontal chip row as a sliver header
// ─────────────────────────────────────────────────────────────────────────────
class LocationFilterDelegate extends SliverPersistentHeaderDelegate {
  final List<Map<String, String>> locationFilters;
  final String selectedLocation;
  final int Function(String) countForLocation;
  final ValueChanged<String> onLocationSelected;

  const LocationFilterDelegate({
    required this.locationFilters,
    required this.selectedLocation,
    required this.countForLocation,
    required this.onLocationSelected,
  });

  @override
  double get minExtent => 56;

  @override
  double get maxExtent => 56;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: kbackground,
      height: 56,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        itemCount: locationFilters.length,
        itemBuilder: (context, i) {
          final label = locationFilters[i]["label"]!;
          return LocationChip(
            label: label,
            count: countForLocation(label),
            isSelected: selectedLocation == label,
            onTap: () => onLocationSelected(label),
          );
        },
      ),
    );
  }

  @override
  bool shouldRebuild(covariant LocationFilterDelegate oldDelegate) =>
      oldDelegate.selectedLocation != selectedLocation;
}

// ─────────────────────────────────────────────────────────────────────────────
// LocationChip — single animated location filter pill
// ─────────────────────────────────────────────────────────────────────────────
class LocationChip extends StatelessWidget {
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  const LocationChip({
    super.key,
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? kPrimaryColor : kBorderColor,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
            const Gap(8),
            // ── Count badge ──────────────────────────────────────────
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withOpacity(0.25)
                    : kPrimaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "$count",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : kPrimaryColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TabBarDelegate — pins the tab bar while scrolling
// ─────────────────────────────────────────────────────────────────────────────
class TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  const TabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: kbackground, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}

// ─────────────────────────────────────────────────────────────────────────────
// AnimatedTabView — fade + slide between tabs without a TabBarView
// ─────────────────────────────────────────────────────────────────────────────
class AnimatedTabView extends StatelessWidget {
  final int index;
  final List<Widget> children;

  const AnimatedTabView({
    super.key,
    required this.index,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(children.length, (i) {
        final active = i == index;
        return IgnorePointer(
          ignoring: !active,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: active ? 1 : 0,
            child: AnimatedSlide(
              duration: const Duration(milliseconds: 250),
              offset: active ? Offset.zero : const Offset(0.1, 0),
              child: children[i],
            ),
          ),
        );
      }),
    );
  }
}