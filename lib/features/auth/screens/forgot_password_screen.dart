import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/features/auth/auth_api.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/forgot_password_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/auth_scaffold.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/forgot_password_body.dart';
import 'package:provider/provider.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ForgotPasswordViewModel>(
      create: (ctx) => ForgotPasswordViewModel(authApi: ctx.read<AuthApi>()),
      child: const AuthScaffold(child: ForgotPasswordBody()),
    );
  }
}
