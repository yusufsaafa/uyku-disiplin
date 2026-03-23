import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/features/home/presentation/pages/home_page.dart';
import 'package:mobile/features/auth/presentation/pages/sign_up_page.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_form_shell.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_input_field.dart';

class SignInPage extends ConsumerWidget {
  const SignInPage({super.key});

  static const String routeName = 'sign-in';
  static const String routePath = '/auth/sign-in';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthFormShell(
      title: 'Sign in to continue',
      subtitle:
          'Access your saved plan and continue building your wake-up routine.',
      primaryButtonLabel: 'Sign in',
      onPrimaryPressed: () {
        ref
            .read(appSessionProvider.notifier)
            .authenticateAndCompleteOnboarding();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Mock sign-in complete. Connect backend later.'),
          ),
        );
        context.go(HomePage.routePath);
      },
      formFields: const Column(
        children: <Widget>[
          AuthInputField(
            label: 'Email',
            hintText: 'Enter your email',
            keyboardType: TextInputType.emailAddress,
          ),
          SizedBox(height: 16),
          AuthInputField(
            label: 'Password',
            hintText: 'Enter your password',
            obscureText: true,
          ),
        ],
      ),
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text('Need an account?'),
          TextButton(
            onPressed: () => context.go(SignUpPage.routePath),
            child: const Text('Sign up'),
          ),
        ],
      ),
    );
  }
}
