import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/profile_header_card.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/profile_info_card.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/profile_logout_button.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/profile_top_bar.dart';
import 'package:provider/provider.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<SessionViewModel>().user;
    if (user == null) {
      return const SizedBox.shrink();
    }
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const ProfileTopBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.page,
                0,
                AppSpacing.page,
                AppSpacing.xl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileHeaderCard(user: user),
                  const SizedBox(height: AppSpacing.lg),
                  ProfileInfoCard(user: user),
                  const SizedBox(height: AppSpacing.xl),
                  const ProfileLogoutButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
