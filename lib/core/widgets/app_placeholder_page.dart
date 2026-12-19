import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_placeholder_view.dart';
import 'package:healthhub_flutter_ui/core/widgets/app_top_bar.dart';

class AppPlaceholderPage extends StatelessWidget {
  const AppPlaceholderPage({
    super.key,
    required this.title,
    required this.icon,
    required this.message,
  });

  final String title;
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Builder(
            builder: (context) => AppTopBar(
              title: title,
              onMenu: () => Scaffold.of(context).openDrawer(),
            ),
          ),
          Expanded(
            child: AppPlaceholderView(
              icon: icon,
              title: title,
              message: message,
            ),
          ),
        ],
      ),
    );
  }
}
