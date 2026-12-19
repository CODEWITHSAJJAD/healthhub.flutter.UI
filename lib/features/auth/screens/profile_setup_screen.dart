import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/profile_setup_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/profile_setup_body.dart';
import 'package:provider/provider.dart';

class ProfileSetupScreen extends StatelessWidget {
  const ProfileSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ProfileSetupViewModel>(
      create: (ctx) =>
          ProfileSetupViewModel(session: ctx.read<SessionViewModel>()),
      child: const ProfileSetupBody(),
    );
  }
}
