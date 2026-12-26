import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/widgets/responsive_layout.dart';

class CreateRequestScreen extends ConsumerStatefulWidget {
  const CreateRequestScreen({super.key});

  @override
  ConsumerState<CreateRequestScreen> createState() =>
      _CreateRequestScreenState();
}

class _CreateRequestScreenState extends ConsumerState<CreateRequestScreen> {
  final _textCtrl = TextEditingController();
  bool _parsing = false;
  String? _error;

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  Future<void> _understandAndReview() async {
    final text = _textCtrl.text.trim();
    if (text.length < 5) {
      setState(() => _error = 'Please describe what you need.');
      return;
    }
    setState(() {
      _parsing = true;
      _error = null;
    });
    try {
      final api = ref.read(serverpodClientProvider);
      final parsed = await api.request.parseNaturalLanguage(text);
      if (!mounted) return;
      context.push('/requests/review', extra: parsed);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _parsing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Flash Request')),
      body: ResponsivePageContainer(
        maxWidth: 680,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppBreakpoints.isDesktop(context) ? 24 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.indigoSoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.auto_awesome_rounded, color: AppColors.indigo),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Describe your need naturally. CampusOn extracts item, intent, location, and deadline for your review.',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.lightTextPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _textCtrl,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText:
                    'e.g. "Need a scientific calculator near the Mechanical Block in the next 30 minutes. Can return it by 4 PM."',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Try an example:',
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ActionChip(
                  label: const Text('Scientific Calculator (30m)'),
                  onPressed: () {
                    _textCtrl.text =
                        'Need a scientific calculator near the Mechanical Block in the next 30 minutes. Can return it by 4 PM.';
                  },
                ),
                ActionChip(
                  label: const Text('USB-C Charger (1h)'),
                  onPressed: () {
                    _textCtrl.text =
                        'Looking to borrow a USB-C laptop charger at Lecture Hall Complex in the next 1 hour.';
                  },
                ),
                ActionChip(
                  label: const Text('Study Chair (Buy)'),
                  onPressed: () {
                    _textCtrl.text =
                        'Looking to buy an affordable hostel study chair near Karakoram Hostel today.';
                  },
                ),
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 14),
              Text(
                _error!,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontSize: 13,
                ),
              ),
            ],
            const SizedBox(height: 24),
            ResponsiveActionButton(
              child: FilledButton.icon(
                onPressed: _parsing ? null : _understandAndReview,
                icon: _parsing
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.auto_awesome_rounded),
                label: Text(_parsing ? 'Understanding...' : 'Understand Request'),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}
