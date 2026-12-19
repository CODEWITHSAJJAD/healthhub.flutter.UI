import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_bottom_nav.dart';

typedef AppTabSelector = void Function(int index);

typedef AppDrawerBuilder = Widget Function(
  BuildContext context,
  int selectedIndex,
  AppTabSelector selectTab,
);

class AppShellController {
  void Function(int index)? _selectTab;
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void selectTab(int index) => _selectTab?.call(index);

  void _attach(void Function(int index) selectTab, int index) {
    _selectTab = selectTab;
    _selectedIndex = index;
  }

  void _detach(void Function(int index) selectTab) {
    if (_selectTab == selectTab) {
      _selectTab = null;
    }
  }

  void _syncIndex(int index) {
    _selectedIndex = index;
  }
}

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.tabs,
    required this.navItems,
    required this.drawerBuilder,
    this.controller,
    this.onCenterAction,
    this.initialIndex = 0,
  });

  final List<Widget> tabs;
  final List<AppBottomNavItem> navItems;
  final AppDrawerBuilder drawerBuilder;
  final AppShellController? controller;
  final void Function(AppTabSelector selectTab)? onCenterAction;
  final int initialIndex;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    widget.controller?._attach(_selectTab, _selectedIndex);
  }

  @override
  void didUpdateWidget(covariant AppShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?._detach(_selectTab);
      widget.controller?._attach(_selectTab, _selectedIndex);
    }
    if (_selectedIndex >= widget.tabs.length && widget.tabs.isNotEmpty) {
      _selectedIndex = widget.tabs.length - 1;
      widget.controller?._syncIndex(_selectedIndex);
    }
  }

  @override
  void dispose() {
    widget.controller?._detach(_selectTab);
    super.dispose();
  }

  void _selectTab(int index) {
    if (index < 0 || index >= widget.tabs.length || _selectedIndex == index) {
      return;
    }
    setState(() => _selectedIndex = index);
    widget.controller?._syncIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: widget.drawerBuilder(context, _selectedIndex, _selectTab),
      body: IndexedStack(index: _selectedIndex, children: widget.tabs),
      bottomNavigationBar: AppBottomNav(
        items: widget.navItems,
        selectedIndex: _selectedIndex,
        onTabSelected: _selectTab,
        onCenterAction: widget.onCenterAction == null
            ? null
            : () => widget.onCenterAction!(_selectTab),
      ),
    );
  }
}
