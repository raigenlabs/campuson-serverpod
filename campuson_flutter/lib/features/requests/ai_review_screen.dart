import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/utilities/formatters.dart';
import '../../shared/widgets/image_upload_field.dart';
import '../../shared/widgets/responsive_layout.dart';

class AiRequestReviewScreen extends ConsumerStatefulWidget {
  const AiRequestReviewScreen({super.key, required this.parsed});

  final ParsedRequest parsed;

  @override
  ConsumerState<AiRequestReviewScreen> createState() =>
      _AiRequestReviewScreenState();
}

class _AiRequestReviewScreenState extends ConsumerState<AiRequestReviewScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _locCtrl;
  late RequestCategory _category;
  late RequestIntent _intent;
  late UrgencyLevel _urgency;
  int _deadlineMinutes = 30;
  DateTime? _customDeadline;
  String? _imageUrl;
  bool _publishing = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.parsed.title);
    _descCtrl = TextEditingController(text: widget.parsed.description);
    _locCtrl = TextEditingController(text: widget.parsed.location ?? '');
    _category = widget.parsed.category;
    _intent = widget.parsed.intent;
    _urgency = widget.parsed.urgency;
    _deadlineMinutes = widget.parsed.requiredInMinutes ?? 60;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _locCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickCustomDeadline() async {
    final now = DateTime.now();
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now.add(const Duration(hours: 2))),
    );
    if (time == null) return;
    var target = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    if (target.isBefore(now)) {
      target = target.add(const Duration(days: 1));
    }
    setState(() {
      _customDeadline = target;
      _deadlineMinutes = target.difference(now).inMinutes.clamp(10, 1440);
    });
  }

  Future<void> _publish() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _publishing = true;
      _error = null;
    });
    try {
      final now = DateTime.now().toUtc();
      final requiredBy = _customDeadline?.toUtc() ??
          now.add(Duration(minutes: _deadlineMinutes));
      final returnBy = widget.parsed.returnInMinutes != null
          ? now.add(Duration(minutes: widget.parsed.returnInMinutes!))
          : null;

      final api = ref.read(serverpodClientProvider);
      final created = await api.request.createRequest(
        title: _titleCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        category: _category,
        intent: _intent,
        itemKeywords: widget.parsed.itemKeywords,
        location: _locCtrl.text.trim(),
        urgency: _urgency,
        requiredBy: requiredBy,
        returnBy: returnBy,
        imageUrl: _imageUrl,
      );

      ref.invalidate(dashboardProvider);
      ref.invalidate(requestsFeedProvider);
      if (!mounted) return;
      context.go('/requests/${created.request.id}');
    } catch (e) {
      setState(() {
        _error = e.toString();
        _publishing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Review Structured Request')),
      body: ResponsivePageContainer(
        maxWidth: 680,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppBreakpoints.isDesktop(context) ? 24 : 20),
          child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: widget.parsed.usedAi
                      ? AppColors.indigoSoft
                      : AppColors.emeraldSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      widget.parsed.usedAi
                          ? Icons.auto_awesome_rounded
                          : Icons.tune_rounded,
                      size: 18,
                      color: widget.parsed.usedAi
                          ? AppColors.indigo
                          : AppColors.emerald,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        widget.parsed.confidenceNote,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.lightTextPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Item / Title'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Title required' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Description required'
                    : null,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<RequestIntent>(
                      value: _intent,
                      items: RequestIntent.values
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(AppFormatters.intentLabel(e)),
                            ),
                          )
                          .toList(),
                      onChanged: (v) =>
                          setState(() => _intent = v ?? _intent),
                      decoration: const InputDecoration(labelText: 'Intent'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<RequestCategory>(
                      value: _category,
                      items: RequestCategory.values
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(AppFormatters.categoryLabel(e)),
                            ),
                          )
                          .toList(),
                      onChanged: (v) =>
                          setState(() => _category = v ?? _category),
                      decoration: const InputDecoration(labelText: 'Category'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _locCtrl,
                decoration: const InputDecoration(
                  labelText: 'Campus Location',
                  hintText: 'e.g. Mechanical Block',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Campus location required'
                    : null,
              ),
              const SizedBox(height: 16),
              Text(
                'Deadline',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final option in [
                    (30, '30 min'),
                    (60, '1 hour'),
                    (240, '4 hours'),
                    (720, 'Today'),
                  ])
                    ChoiceChip(
                      label: Text(option.$2),
                      selected: _customDeadline == null &&
                          _deadlineMinutes == option.$1,
                      onSelected: (_) => setState(() {
                        _customDeadline = null;
                        _deadlineMinutes = option.$1;
                      }),
                    ),
                  ActionChip(
                    avatar: const Icon(Icons.schedule_rounded, size: 16),
                    label: Text(
                      _customDeadline != null ? 'Custom set' : 'Custom',
                    ),
                    onPressed: _pickCustomDeadline,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ImageUploadField(
                folder: 'requests',
                onChanged: (url) => _imageUrl = url,
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 22),
              ResponsiveActionButton(
                child: FilledButton(
                  onPressed: _publishing ? null : _publish,
                  child: _publishing
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Publish & Find Smart Matches'),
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
