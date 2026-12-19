import 'package:flutter/material.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/session_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/viewmodels/signup_viewmodel.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/auth_scaffold.dart';
import 'package:healthhub_flutter_ui/features/auth/widgets/signup_body.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SignupViewModel>(
      create: (ctx) => SignupViewModel(session: ctx.read<SessionViewModel>()),
      child: const AuthScaffold(child: SignupBody()),
    );
  }
}
