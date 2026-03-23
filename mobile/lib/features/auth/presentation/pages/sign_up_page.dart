import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/features/auth/presentation/pages/sign_in_page.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_form_shell.dart';
import 'package:mobile/features/auth/presentation/widgets/auth_input_field.dart';
import 'package:mobile/features/home/presentation/pages/home_page.dart';

class SignUpPage extends ConsumerWidget {
  const SignUpPage({super.key});

  static const String routeName = 'sign-up';
  static const String routePath = '/auth/sign-up';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthFormShell(
      title: 'Create your Sleep Discipline account',
      subtitle:
          'Save your plan, keep your streak, and use your commitment settings every morning.',
      primaryButtonLabel: 'Create account',
      onPrimaryPressed: () {
        ref
            .read(appSessionProvider.notifier)
            .authenticateAndCompleteOnboarding();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Mock sign-up complete. Connect backend later.'),
          ),
        );
        context.go(HomePage.routePath);
      },
      formFields: const Column(
        children: <Widget>[
          AuthInputField(
            label: 'Name',
            hintText: 'Enter your name',
          ),
          SizedBox(height: 16),
          AuthInputField(
            label: 'Email',
            hintText: 'Enter your email',
            keyboardType: TextInputType.emailAddress,
          ),
          SizedBox(height: 16),
          AuthInputField(
            label: 'Password',
            hintText: 'Create a password',
            obscureText: true,
          ),
        ],
      ),
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text('Already have an account?'),
          TextButton(
            onPressed: () => context.go(SignInPage.routePath),
            child: const Text('Sign in'),
          ),
        ],
      ),
    );
  }
}
