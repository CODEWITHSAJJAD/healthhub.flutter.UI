import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/core/theme/app_theme.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/auth_scaffold.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/profile_setup_form.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/profile_setup_header.dart';

class ProfileSetupBody extends StatelessWidget {
  const ProfileSetupBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ProfileSetupHeader(),
          SizedBox(height: AppSpacing.xl),
          ProfileSetupForm(),
        ],
      ),
    );
  }
}
