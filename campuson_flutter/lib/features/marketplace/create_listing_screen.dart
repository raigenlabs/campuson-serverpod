import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../shared/providers/client_provider.dart';
import '../../shared/utilities/formatters.dart';
import '../../shared/widgets/image_upload_field.dart';
import '../../shared/widgets/responsive_layout.dart';

class CreateListingScreen extends ConsumerStatefulWidget {
  const CreateListingScreen({super.key});

  @override
  ConsumerState<CreateListingScreen> createState() =>
      _CreateListingScreenState();
}

class _CreateListingScreenState extends ConsumerState<CreateListingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _locCtrl = TextEditingController();

  RequestCategory _category = RequestCategory.academicEquipment;
  OfferType _offerType = OfferType.lend;
  ItemCondition _condition = ItemCondition.good;
  String? _imageUrl;
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _priceCtrl.dispose();
    _locCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final api = ref.read(serverpodClientProvider);
      final price = _offerType == OfferType.sell
          ? double.tryParse(_priceCtrl.text.trim())
          : null;
      final created = await api.marketplace.createOffer(
        title: _titleCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        category: _category,
        offerType: _offerType,
        price: price,
        condition: _condition,
        location: _locCtrl.text.trim(),
        imageUrl: _imageUrl,
      );
      ref.invalidate(dashboardProvider);
      ref.invalidate(marketplaceFeedProvider);
      if (mounted) context.go('/marketplace/${created.offer.id}');
    } catch (e) {
      setState(() {
        _error = e.toString();
        _submitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Listing')),
      body: ResponsivePageContainer(
        maxWidth: 680,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppBreakpoints.isDesktop(context) ? 24 : 20),
          child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Item Title',
                  hintText: 'e.g. Casio fx-991EX Scientific Calculator',
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Title required' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Condition, availability hours, accessories...',
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Description required'
                    : null,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<OfferType>(
                      value: _offerType,
                      items: OfferType.values
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(AppFormatters.offerTypeLabel(e)),
                            ),
                          )
                          .toList(),
                      onChanged: (v) =>
                          setState(() => _offerType = v ?? _offerType),
                      decoration: const InputDecoration(labelText: 'Type'),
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
              if (_offerType == OfferType.sell) ...[
                const SizedBox(height: 14),
                TextFormField(
                  controller: _priceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Price (₹)',
                    prefixIcon: Icon(Icons.currency_rupee_rounded),
                  ),
                  validator: (v) {
                    if (_offerType != OfferType.sell) return null;
                    final parsed = double.tryParse(v ?? '');
                    if (parsed == null || parsed < 0) {
                      return 'Enter valid price';
                    }
                    return null;
                  },
                ),
              ],
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<ItemCondition>(
                      value: _condition,
                      items: ItemCondition.values
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(AppFormatters.conditionLabel(e)),
                            ),
                          )
                          .toList(),
                      onChanged: (v) =>
                          setState(() => _condition = v ?? _condition),
                      decoration: const InputDecoration(labelText: 'Condition'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _locCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Campus Location',
                        hintText: 'Mechanical Block',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Location required'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ImageUploadField(
                folder: 'offers',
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
                      : const Text('Publish Listing'),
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
