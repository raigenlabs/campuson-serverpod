import 'dart:async';

import 'package:flutter/material.dart';

import '../design_system/app_colors.dart';
import '../design_system/app_theme.dart';
import '../utilities/formatters.dart';

/// Live ticking countdown badge using JetBrains Mono.
/// Server remains authoritative for actual expiration.
class CountdownBadge extends StatefulWidget {
  const CountdownBadge({
    super.key,
    required this.expiresAt,
    this.compact = false,
  });

  final DateTime expiresAt;
  final bool compact;

  @override
  State<CountdownBadge> createState() => _CountdownBadgeState();
}

class _CountdownBadgeState extends State<CountdownBadge> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final diff = widget.expiresAt.toLocal().difference(DateTime.now());
    final isExpired = diff.isNegative || diff.inSeconds <= 0;
    final isUrgent = !isExpired && diff.inMinutes <= 45;

    final Color bg;
    final Color fg;
    if (isExpired) {
      bg = Theme.of(context).colorScheme.surfaceContainerHighest;
      fg = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6);
    } else if (isUrgent) {
      bg = AppColors.urgencyOrangeSoft;
      fg = AppColors.urgencyOrange;
    } else {
      bg = AppColors.indigoSoft;
      fg = AppColors.indigo;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: widget.compact ? 8 : 10,
        vertical: widget.compact ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isExpired ? Icons.timer_off_outlined : Icons.bolt_rounded,
            size: widget.compact ? 13 : 15,
            color: fg,
          ),
          const SizedBox(width: 4),
          Text(
            AppFormatters.countdownText(widget.expiresAt),
            style: AppTheme.monoStyle(
              fontSize: widget.compact ? 11 : 12,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
