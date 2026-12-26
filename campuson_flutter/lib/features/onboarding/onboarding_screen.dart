import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/widgets/responsive_layout.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  bool _seeding = false;

  Future<void> _seedDemo() async {
    setState(() => _seeding = true);
    try {
      final api = ref.read(serverpodClientProvider);
      final res = await api.seed.seedDemoData();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Demo campus ready (${res['campuses'] ?? 2} campuses, ${res['offers'] ?? 0} offers).',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not seed demo data: $e')),
      );
    } finally {
      if (mounted) setState(() => _seeding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = AppBreakpoints.isDesktop(context);

    return Scaffold(
      body: SafeArea(
        child: isDesktop ? _buildDesktop(context) : _buildMobile(context),
      ),
    );
  }

  Widget _buildDesktop(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.indigoSoft,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.bolt_rounded,
                        size: 36,
                        color: AppColors.indigo,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'CampusOn 2.0',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontSize: 40,
                            letterSpacing: -1.0,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your Campus, Online.',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.indigo,
                            fontSize: 22,
                          ),
                    ),
                    const SizedBox(height: 18),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Text(
                        'Turn scattered campus needs into instant, verified connections. '
                        'Post a Flash Request in plain English, get ranked Smart Matches, '
                        'and coordinate in real time.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              height: 1.6,
                              fontSize: 16,
                            ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        FilledButton(
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 16,
                            ),
                          ),
                          onPressed: () => context.go('/auth'),
                          child: const Text('Get Started'),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 16,
                            ),
                          ),
                          onPressed: _seeding ? null : _seedDemo,
                          icon: _seeding
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.science_outlined, size: 18),
                          label: const Text('Initialize Demo Campus Data'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 48),
              Expanded(
                flex: 5,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Built for Verified Campuses',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 20),
                        const _FeatureRow(
                          icon: Icons.auto_awesome_rounded,
                          title: 'Smart Campus Matching',
                          subtitle:
                              'Transparent weighted matching across campus offers.',
                        ),
                        const SizedBox(height: 20),
                        const _FeatureRow(
                          icon: Icons.verified_user_outlined,
                          title: 'Verified Campus Isolation',
                          subtitle:
                              'Only students with approved academic emails.',
                        ),
                        const SizedBox(height: 20),
                        const _FeatureRow(
                          icon: Icons.forum_outlined,
                          title: 'Real-Time Coordination',
                          subtitle:
                              'Live Serverpod streams for matches, chat, and alerts.',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobile(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: (constraints.maxHeight - 48).clamp(0, double.infinity),
          ),
          child: IntrinsicHeight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.indigoSoft,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.bolt_rounded,
                    size: 36,
                    color: AppColors.indigo,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'CampusOn 2.0',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Your Campus, Online.',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.indigo,
                      ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Turn scattered campus needs into instant, verified connections. '
                  'Post a Flash Request in plain English, get ranked Smart Matches, '
                  'and coordinate in real time.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        height: 1.5,
                      ),
                ),
                const SizedBox(height: 28),
                const _FeatureRow(
                  icon: Icons.auto_awesome_rounded,
                  title: 'Smart Campus Matching',
                  subtitle: 'Transparent weighted matching across campus offers.',
                ),
                const SizedBox(height: 14),
                const _FeatureRow(
                  icon: Icons.verified_user_outlined,
                  title: 'Verified Campus Isolation',
                  subtitle: 'Only students with approved academic emails.',
                ),
                const SizedBox(height: 14),
                const _FeatureRow(
                  icon: Icons.forum_outlined,
                  title: 'Real-Time Coordination',
                  subtitle:
                      'Live Serverpod streams for matches, chat, and alerts.',
                ),
                const Spacer(),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => context.go('/auth'),
                    child: const Text('Get Started'),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _seeding ? null : _seedDemo,
                    icon: _seeding
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.science_outlined, size: 18),
                    label: const Text('Initialize Demo Campus Data'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: AppColors.indigo),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
