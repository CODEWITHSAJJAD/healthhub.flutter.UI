import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';

class AppBottomNavItem {
  const AppBottomNavItem({
    required this.label,
    required this.icon,
    this.selectedIcon,
    this.isCenterAction = false,
  });

  final String label;
  final IconData icon;
  final IconData? selectedIcon;
  final bool isCenterAction;
}

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onTabSelected,
    this.onCenterAction,
  });

  final List<AppBottomNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback? onCenterAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final hasCenterAction = items.any((item) => item.isCenterAction);
    final topSpace = hasCenterAction ? 16.0 : 0.0;

    var tabIndex = 0;
    final children = <Widget>[];
    for (final item in items) {
      if (item.isCenterAction) {
        children.add(const Expanded(child: SizedBox.shrink()));
        continue;
      }
      final index = tabIndex++;
      children.add(
        Expanded(
          child: _BottomNavTab(
            item: item,
            selected: selectedIndex == index,
            onTap: () => onTabSelected(index),
          ),
        ),
      );
    }

    return SizedBox(
      height: 64 + bottomInset + topSpace,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: topSpace,
            left: 0,
            right: 0,
            bottom: 0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surfaceContainerLowest,
                border: Border(top: BorderSide(color: colors.outlineVariant)),
              ),
              child: SafeArea(top: false, child: Row(children: children)),
            ),
          ),
          if (hasCenterAction)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Center(
                child: _CenterActionButton(
                  item: items.firstWhere((item) => item.isCenterAction),
                  onTap: onCenterAction,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _BottomNavTab extends StatelessWidget {
  const _BottomNavTab({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final AppBottomNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = selected ? colors.primary : colors.onSurfaceVariant;
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: InkResponse(
        onTap: onTap,
        radius: 36,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              selected ? (item.selectedIcon ?? item.icon) : item.icon,
              size: 22,
              color: foreground,
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.appText.labelSmall.copyWith(color: foreground),
            ),
          ],
        ),
      ),
    );
  }
}

class _CenterActionButton extends StatelessWidget {
  const _CenterActionButton({required this.item, this.onTap});

  final AppBottomNavItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      label: item.label,
      child: Tooltip(
        message: item.label,
        child: Material(
          color: colors.primary,
          shape: CircleBorder(
            side: BorderSide(color: colors.surface, width: 4),
          ),
          elevation: 3,
          shadowColor: colors.shadow.withValues(alpha: 0.25),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 48,
              height: 48,
              child: Icon(item.icon, size: 22, color: colors.onPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
