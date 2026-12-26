import 'package:campuson_client/campuson_client.dart';
import 'package:flutter/material.dart';

import '../design_system/app_colors.dart';
import '../design_system/app_theme.dart';
import '../utilities/formatters.dart';
import 'campus_avatar.dart';

class MarketplaceCard extends StatelessWidget {
  const MarketplaceCard({
    super.key,
    required this.item,
    required this.onTap,
    this.width,
  });

  final OfferWithOwner item;
  final VoidCallback onTap;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final offer = item.offer;
    final owner = item.owner;

    return SizedBox(
      width: width,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (offer.imageUrl != null && offer.imageUrl!.isNotEmpty)
                SizedBox(
                  height: 120,
                  width: double.infinity,
                  child: Image.network(
                    offer.imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _PlaceholderBanner(
                      category: offer.category,
                    ),
                  ),
                )
              else
                _PlaceholderBanner(category: offer.category),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: offer.offerType == OfferType.lend
                                ? AppColors.indigoSoft
                                : AppColors.emeraldSoft,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            AppFormatters.offerTypeLabel(offer.offerType),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: offer.offerType == OfferType.lend
                                  ? AppColors.indigo
                                  : AppColors.emerald,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          AppFormatters.priceLabel(
                            offer.offerType,
                            offer.price,
                          ),
                          style: AppTheme.monoStyle(
                            fontSize: 12,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      offer.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 15,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${AppFormatters.conditionLabel(offer.condition)} • ${offer.location}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 12,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        CampusAvatar(
                          name: owner.name,
                          imageUrl: owner.avatarUrl,
                          radius: 12,
                          isVerified: owner.isVerified,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            owner.name,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlaceholderBanner extends StatelessWidget {
  const _PlaceholderBanner({required this.category});

  final RequestCategory category;

  IconData get _icon {
    switch (category) {
      case RequestCategory.booksAndNotes:
        return Icons.menu_book_rounded;
      case RequestCategory.electronics:
        return Icons.devices_rounded;
      case RequestCategory.academicEquipment:
        return Icons.calculate_rounded;
      case RequestCategory.hostelEssentials:
        return Icons.bed_rounded;
      case RequestCategory.furniture:
        return Icons.chair_rounded;
      case RequestCategory.sports:
        return Icons.sports_tennis_rounded;
      case RequestCategory.lostFound:
        return Icons.manage_search_rounded;
      case RequestCategory.assistance:
        return Icons.volunteer_activism_rounded;
      case RequestCategory.other:
        return Icons.inventory_2_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      width: double.infinity,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Center(
        child: Icon(
          _icon,
          size: 30,
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.7),
        ),
      ),
    );
  }
}
