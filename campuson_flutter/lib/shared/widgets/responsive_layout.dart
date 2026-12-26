import 'package:flutter/material.dart';

/// Breakpoints and reusable responsive layout utilities for CampusOn.
/// Mobile (< 600px) preserves the original mobile experience unchanged.
class AppBreakpoints {
  AppBreakpoints._();

  static const double mobile = 600;
  static const double tablet = 900;
  static const double desktop = 1200;
  static const double largeDesktop = 1440;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobile;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= mobile && w < tablet;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tablet;

  static bool isWideDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktop;
}

/// Centers content within a [maxWidth] container on larger viewports
/// while preserving mobile padding unchanged.
class ResponsivePageContainer extends StatelessWidget {
  const ResponsivePageContainer({
    super.key,
    required this.child,
    this.maxWidth = 1280,
    this.mobilePadding = EdgeInsets.zero,
    this.desktopPadding = const EdgeInsets.symmetric(horizontal: 24),
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry mobilePadding;
  final EdgeInsetsGeometry desktopPadding;

  @override
  Widget build(BuildContext context) {
    final isDesktop = AppBreakpoints.isDesktop(context);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: isDesktop ? desktopPadding : mobilePadding,
          child: child,
        ),
      ),
    );
  }
}

/// Wraps a primary or secondary action button so it is full-width on mobile
/// and intrinsic/constrained on desktop.
class ResponsiveActionButton extends StatelessWidget {
  const ResponsiveActionButton({
    super.key,
    required this.child,
    this.desktopMinWidth = 180,
    this.alignment = Alignment.centerLeft,
  });

  final Widget child;
  final double desktopMinWidth;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    if (!AppBreakpoints.isDesktop(context)) {
      return SizedBox(width: double.infinity, child: child);
    }
    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: desktopMinWidth),
        child: child,
      ),
    );
  }
}

/// Computes responsive grid column count based on available content width.
int responsiveColumnCount(
  double availableWidth, {
  int mobile = 1,
  int tablet = 2,
  int smallDesktop = 3,
  int standardDesktop = 4,
  int largeDesktop = 4,
}) {
  if (availableWidth < AppBreakpoints.mobile) return mobile;
  if (availableWidth < AppBreakpoints.tablet) return tablet;
  if (availableWidth < 1140) return smallDesktop;
  if (availableWidth < 1440) return standardDesktop;
  return largeDesktop;
}
