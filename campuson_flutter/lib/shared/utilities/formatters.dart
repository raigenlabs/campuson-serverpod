import 'package:campuson_client/campuson_client.dart';
import 'package:intl/intl.dart';

class AppFormatters {
  AppFormatters._();

  static String categoryLabel(RequestCategory category) {
    switch (category) {
      case RequestCategory.booksAndNotes:
        return 'Books & Notes';
      case RequestCategory.electronics:
        return 'Electronics';
      case RequestCategory.academicEquipment:
        return 'Academic Gear';
      case RequestCategory.hostelEssentials:
        return 'Hostel';
      case RequestCategory.furniture:
        return 'Furniture';
      case RequestCategory.sports:
        return 'Sports';
      case RequestCategory.lostFound:
        return 'Lost & Found';
      case RequestCategory.assistance:
        return 'Assistance';
      case RequestCategory.other:
        return 'Other';
    }
  }

  static String intentLabel(RequestIntent intent) {
    switch (intent) {
      case RequestIntent.borrow:
        return 'Borrow';
      case RequestIntent.buy:
        return 'Buy';
      case RequestIntent.findResource:
        return 'Find';
      case RequestIntent.lostItem:
        return 'Lost Item';
      case RequestIntent.assistance:
        return 'Assistance';
    }
  }

  static String offerTypeLabel(OfferType type) {
    switch (type) {
      case OfferType.sell:
        return 'For Sale';
      case OfferType.lend:
        return 'Borrow / Lend';
      case OfferType.giveAway:
        return 'Free';
    }
  }

  static String conditionLabel(ItemCondition condition) {
    switch (condition) {
      case ItemCondition.brandNew:
        return 'Brand New';
      case ItemCondition.likeNew:
        return 'Like New';
      case ItemCondition.good:
        return 'Good';
      case ItemCondition.fair:
        return 'Fair';
      case ItemCondition.wellUsed:
        return 'Well Used';
    }
  }

  static String requestStatusLabel(RequestStatus status) {
    switch (status) {
      case RequestStatus.active:
        return 'Active';
      case RequestStatus.matched:
        return 'Matched';
      case RequestStatus.inProgress:
        return 'In Progress';
      case RequestStatus.fulfilled:
        return 'Fulfilled';
      case RequestStatus.expired:
        return 'Expired';
      case RequestStatus.cancelled:
        return 'Cancelled';
    }
  }

  static String countdownText(DateTime expiresAt) {
    final diff = expiresAt.toLocal().difference(DateTime.now());
    if (diff.isNegative || diff.inSeconds <= 0) {
      return 'EXPIRED';
    }
    if (diff.inDays >= 1) {
      return '${diff.inDays}d ${diff.inHours % 24}h';
    }
    if (diff.inHours >= 1) {
      final mins = (diff.inMinutes % 60).toString().padLeft(2, '0');
      return '${diff.inHours}h ${mins}m';
    }
    final mins = diff.inMinutes.toString().padLeft(2, '0');
    final secs = (diff.inSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  static String relativeTime(DateTime dt) {
    final local = dt.toLocal();
    final diff = DateTime.now().difference(local);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('MMM d').format(local);
  }

  static String priceLabel(OfferType type, double? price) {
    if (type == OfferType.lend) return 'Free to borrow';
    if (type == OfferType.giveAway) return 'Free';
    if (price == null) return 'Contact for price';
    return '₹${price.toStringAsFixed(price.truncateToDouble() == price ? 0 : 2)}';
  }
}
