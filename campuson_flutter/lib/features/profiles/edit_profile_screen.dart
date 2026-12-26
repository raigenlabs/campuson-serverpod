import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/providers/client_provider.dart';
import '../../shared/widgets/image_upload_field.dart';
import '../../shared/widgets/responsive_layout.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _deptCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();
  int _year = 1;
  String? _avatarUrl;
  bool _saving = false;
  bool _initialized = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _deptCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final api = ref.read(serverpodClientProvider);
      await api.profile.updateMyProfile(
        name: _nameCtrl.text.trim(),
        department: _deptCtrl.text.trim(),
        year: _year,
        bio: _bioCtrl.text.trim(),
        avatarUrl: _avatarUrl,
      );
      ref.invalidate(dashboardProvider);
      ref.invalidate(onboardingProfileProvider);
      if (mounted) context.pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(onboardingProfileProvider).valueOrNull;
    if (profile != null && !_initialized) {
      _nameCtrl.text = profile.name;
      _deptCtrl.text = profile.department;
      _bioCtrl.text = profile.bio ?? '';
      _year = profile.year;
      _avatarUrl = profile.avatarUrl;
      _initialized = true;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: ResponsivePageContainer(
        maxWidth: 640,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppBreakpoints.isDesktop(context) ? 24 : 20),
          child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ImageUploadField(
                folder: 'avatars',
                initialUrl: _avatarUrl,
                onChanged: (url) => _avatarUrl = url,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Full Name'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _deptCtrl,
                decoration: const InputDecoration(labelText: 'Department'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<int>(
                value: _year,
                items: [1, 2, 3, 4, 5]
                    .map((y) => DropdownMenuItem(value: y, child: Text('Year $y')))
                    .toList(),
                onChanged: (v) => setState(() => _year = v ?? 1),
                decoration: const InputDecoration(labelText: 'Year'),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _bioCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Bio'),
              ),
              const SizedBox(height: 22),
              ResponsiveActionButton(
                child: FilledButton(
                  onPressed: _saving ? null : _save,
                  child: Text(_saving ? 'Saving...' : 'Save Changes'),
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
