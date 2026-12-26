import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/design_system/app_colors.dart';
import '../../shared/providers/client_provider.dart';
import '../../shared/widgets/responsive_layout.dart';

class CampusSelectionScreen extends ConsumerStatefulWidget {
  const CampusSelectionScreen({super.key});

  @override
  ConsumerState<CampusSelectionScreen> createState() =>
      _CampusSelectionScreenState();
}

class _CampusSelectionScreenState extends ConsumerState<CampusSelectionScreen> {
  List<Campus> _campuses = [];
  Campus? _selectedCampus;
  bool _loading = true;
  bool _submitting = false;
  String? _error;

  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _deptCtrl = TextEditingController(text: 'Mechanical Engineering');
  int _year = 3;

  @override
  void initState() {
    super.initState();
    _loadCampuses();
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _nameCtrl.dispose();
    _deptCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadCampuses() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final api = ref.read(serverpodClientProvider);
      var campuses = await api.campus.listCampuses();
      if (campuses.isEmpty) {
        await api.seed.seedDemoData();
        campuses = await api.campus.listCampuses();
      }
      setState(() {
        _campuses = campuses;
        _selectedCampus = campuses.isNotEmpty ? campuses.first : null;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _submit() async {
    if (_selectedCampus == null || !_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final api = ref.read(serverpodClientProvider);
      await api.campus.joinCampus(
        campusId: _selectedCampus!.id!,
        institutionalEmail: _emailCtrl.text.trim(),
        name: _nameCtrl.text.trim(),
        department: _deptCtrl.text.trim(),
        year: _year,
      );
      ref.invalidate(onboardingProfileProvider);
      ref.invalidate(dashboardProvider);
      if (mounted) context.go('/home');
    } catch (e) {
      setState(() {
        _error = e.toString();
        _submitting = false;
      });
    }
  }

  void _fillDemo(String email, String name, String dept) {
    _emailCtrl.text = email;
    _nameCtrl.text = name;
    _deptCtrl.text = dept;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify Campus Membership')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(
                  AppBreakpoints.isDesktop(context) ? 32 : 20,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                    Text(
                      'Select your campus',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<Campus>(
                      value: _selectedCampus,
                      items: _campuses
                          .map(
                            (c) => DropdownMenuItem(
                              value: c,
                              child: Text('${c.shortName} — ${c.city}'),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _selectedCampus = v),
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.school_outlined),
                      ),
                    ),
                    if (_selectedCampus != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Approved domains: ${_selectedCampus!.approvedEmailDomains.join(', ')}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.indigo,
                              fontSize: 12,
                            ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      children: [
                        ActionChip(
                          label: const Text('Demo: Arjun (IITD)'),
                          onPressed: () => _fillDemo(
                            'arjun@iitd.ac.in',
                            'Arjun Mehta',
                            'Mechanical Engineering',
                          ),
                        ),
                        ActionChip(
                          label: const Text('Demo: Priya (IITD)'),
                          onPressed: () => _fillDemo(
                            'priya@iitd.ac.in',
                            'Priya Sharma',
                            'Electrical Engineering',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Institutional Email',
                        hintText: 'you@iitd.ac.in',
                        prefixIcon: Icon(Icons.alternate_email_rounded),
                      ),
                      validator: (v) =>
                          (v == null || !v.contains('@')) ? 'Valid email required' : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _nameCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        prefixIcon: Icon(Icons.person_outline_rounded),
                      ),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Name required' : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _deptCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Department',
                        prefixIcon: Icon(Icons.apartment_rounded),
                      ),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Department required' : null,
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<int>(
                      value: _year,
                      items: [1, 2, 3, 4, 5]
                          .map(
                            (y) => DropdownMenuItem(
                              value: y,
                              child: Text('Year $y'),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _year = v ?? 1),
                      decoration: const InputDecoration(
                        labelText: 'Year of Study',
                        prefixIcon: Icon(Icons.calendar_today_outlined),
                      ),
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
                    const SizedBox(height: 22),
                    ResponsiveActionButton(
                      child: FilledButton(
                        onPressed: _submitting ? null : _submit,
                        child: _submitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Verify & Enter Campus'),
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
