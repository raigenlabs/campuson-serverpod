import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/widgets/responsive_layout.dart';

class AuthScreen extends ConsumerWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final client = ref.watch(serverpodClientProvider);
    final isDesktop = AppBreakpoints.isDesktop(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign In to CampusOn'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/onboarding'),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(isDesktop ? 32 : 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.indigoSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Academic Email Authentication',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.indigo,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Sign up or log in with your campus email (e.g. arjun@iitd.ac.in or priya@iitd.ac.in for the IIT Delhi demo). In local dev, verification codes print to the Serverpod server console.',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: SignInWidget(
                        client: client,
                        onAuthenticated: () async {
                          ref.invalidate(onboardingProfileProvider);
                          final profile =
                              await ref.read(onboardingProfileProvider.future);
                          if (!context.mounted) return;
                          if (profile == null || profile.campusId == null) {
                            context.go('/campus-select');
                          } else {
                            context.go('/home');
                          }
                        },
                        onError: (error) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Auth error: $error')),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
