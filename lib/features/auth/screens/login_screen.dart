import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/login_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/auth_scaffold.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/login_body.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LoginViewModel>(
      create: (ctx) => LoginViewModel(session: ctx.read<SessionViewModel>()),
      child: const AuthScaffold(child: LoginBody()),
    );
  }
}
