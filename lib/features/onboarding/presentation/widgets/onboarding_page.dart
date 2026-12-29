import 'package:dorak/core/constants/asset_paths.dart';
import 'package:dorak/core/l10n/l10n_extension.dart';
import 'package:dorak/core/theme/status_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Single slide layout inside the 3-part onboarding flow.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    this.topControl,
    required this.heroCard,
    required this.headline,
    required this.body,
  });

  final Widget? topControl;
  final Widget heroCard;
  final String headline;
  final String body;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (topControl != null) ...[
                    topControl!,
                    const SizedBox(height: 20),
                  ],
                  heroCard,
                  const SizedBox(height: 20),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: Column(
                      children: [
                        Text(
                          headline,
                          textAlign: TextAlign.center,
                          style: textTheme.displayMedium?.copyWith(
                            color: scheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          body,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyLarge?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Accessible first-time `العربية | English` segmented pill on Onboarding Step 1.
class OnboardingLanguageSegmentedControl extends StatelessWidget {
  const OnboardingLanguageSegmentedControl({
    super.key,
    required this.isArabicSelected,
    required this.onSelectLanguageCode,
  });

  final bool isArabicSelected;
  final ValueChanged<String> onSelectLanguageCode;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Semantics(
      container: true,
      label: l10n.toggleLanguageTooltip,
      child: Container(
        width: 224,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Row(
          children: [
            Expanded(
              child: _LanguagePillSegment(
                key: const Key('onboarding_lang_ar'),
                label: l10n.languageArabic,
                selected: isArabicSelected,
                onTap: () => onSelectLanguageCode('ar'),
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: _LanguagePillSegment(
                key: const Key('onboarding_lang_en'),
                label: l10n.languageEnglish,
                selected: !isArabicSelected,
                onTap: () => onSelectLanguageCode('en'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguagePillSegment extends StatelessWidget {
  const _LanguagePillSegment({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: selected ? scheme.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 40),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                label,
                style: textTheme.labelMedium?.copyWith(
                  color:
                      selected ? scheme.onPrimary : scheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Outer tinted container shared by all three Stitch onboarding hero previews.
class _OnboardingHeroShell extends StatelessWidget {
  const _OnboardingHeroShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = scheme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.primaryContainer.withValues(alpha: isDark ? 0.45 : 0.55),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: child,
    );
  }
}

/// Step 1 hero card: "Family Circle" (`جمعية العائلة`) using the Dorak app icon
/// image (`AssetImage` by default, or any `ImageProvider` such as `NetworkImage`).
class FamilyCirclePreviewCard extends StatelessWidget {
  const FamilyCirclePreviewCard({
    super.key,
    this.circleIconImage = const AssetImage(AssetPaths.appIcon),
  });

  final ImageProvider circleIconImage;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final isDark = scheme.brightness == Brightness.dark;
    final cardSurface =
        isDark ? scheme.surfaceContainerLow : scheme.surfaceContainerLowest;

    return _OnboardingHeroShell(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image(
                    key: const Key('family_circle_app_icon'),
                    image: circleIconImage,
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.account_balance_wallet,
                        size: 20,
                        color: scheme.onPrimary,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.onboardingStep1CardTitle,
                        style: textTheme.titleMedium?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                      Text(
                        l10n.onboardingStep1CardMeta,
                        style: textTheme.labelMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.casino_outlined,
                        size: 14,
                        color: scheme.onSecondaryContainer,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        l10n.onboardingStep1DrawBadge,
                        style: textTheme.labelMedium?.copyWith(
                          color: scheme.onSecondaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Divider(color: scheme.outlineVariant, height: 1),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      l10n.onboardingStep1InviteUrl,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelMedium?.copyWith(
                        color: scheme.primary,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.share_outlined,
                        size: 16,
                        color: scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          l10n.onboardingStep1InviteChip,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Step 2 hero card: round collection progress banner + semantic Paid/Pending rows.
class PaymentTrackingPreviewCard extends StatelessWidget {
  const PaymentTrackingPreviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statusColors =
        Theme.of(context).extension<StatusColors>() ?? StatusColors.light;
    final l10n = context.l10n;
    final isDark = scheme.brightness == Brightness.dark;
    final bannerBg = isDark ? scheme.primaryContainer : scheme.primary;
    final bannerFg =
        isDark ? scheme.onPrimaryContainer : scheme.onPrimary;

    return _OnboardingHeroShell(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: bannerBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        l10n.onboardingStep2TurnLabel,
                        style: textTheme.labelMedium?.copyWith(
                          color: bannerFg.withValues(alpha: 0.9),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.onboardingStep2ProgressLabel,
                      style: textTheme.labelMedium?.copyWith(
                        color: bannerFg,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: bannerFg.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  alignment: AlignmentDirectional.centerStart,
                  clipBehavior: Clip.antiAlias,
                  child: FractionallySizedBox(
                    widthFactor: 0.75,
                    child: Container(
                      decoration: BoxDecoration(
                        color: bannerFg,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _MemberPaymentPreviewRow(
            memberName: l10n.onboardingStep2Member1,
            statusLabel: l10n.onboardingStep2StatusPaid,
            statusIcon: Icons.check_circle_outline,
            badgeBackground: statusColors.paidContainer,
            badgeForeground: statusColors.onPaidContainer,
          ),
          const SizedBox(height: 8),
          _MemberPaymentPreviewRow(
            memberName: l10n.onboardingStep2Member2,
            statusLabel: l10n.onboardingStep2StatusPending,
            statusIcon: Icons.schedule,
            badgeBackground: statusColors.pendingContainer,
            badgeForeground: statusColors.onPendingContainer,
          ),
        ],
      ),
    );
  }
}

class _MemberPaymentPreviewRow extends StatelessWidget {
  const _MemberPaymentPreviewRow({
    required this.memberName,
    required this.statusLabel,
    required this.statusIcon,
    required this.badgeBackground,
    required this.badgeForeground,
  });

  final String memberName;
  final String statusLabel;
  final IconData statusIcon;
  final Color badgeBackground;
  final Color badgeForeground;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = scheme.brightness == Brightness.dark;
    final cardSurface =
        isDark ? scheme.surfaceContainerLow : scheme.surfaceContainerLowest;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              memberName,
              style: textTheme.titleMedium?.copyWith(color: scheme.onSurface),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: badgeBackground,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(statusIcon, size: 14, color: badgeForeground),
                const SizedBox(width: 4),
                Text(
                  statusLabel,
                  style: textTheme.labelMedium?.copyWith(
                    color: badgeForeground,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Step 3 hero card: gentle due-date reminder & upcoming payout turn cards.
class RemindersPreviewCard extends StatelessWidget {
  const RemindersPreviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final statusColors =
        Theme.of(context).extension<StatusColors>() ?? StatusColors.light;
    final l10n = context.l10n;

    return _OnboardingHeroShell(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ReminderItemCard(
            icon: Icons.notifications_active_outlined,
            iconBackground: statusColors.pendingContainer,
            iconForeground: statusColors.onPendingContainer,
            title: l10n.onboardingStep3Rem1Title,
            subtitle: l10n.onboardingStep3Rem1Desc,
          ),
          const SizedBox(height: 8),
          _ReminderItemCard(
            icon: Icons.event_available_outlined,
            iconBackground: statusColors.paidContainer,
            iconForeground: statusColors.onPaidContainer,
            title: l10n.onboardingStep3Rem2Title,
            subtitle: l10n.onboardingStep3Rem2Desc,
          ),
        ],
      ),
    );
  }
}

class _ReminderItemCard extends StatelessWidget {
  const _ReminderItemCard({
    required this.icon,
    required this.iconBackground,
    required this.iconForeground,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconForeground;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = scheme.brightness == Brightness.dark;
    final cardSurface =
        isDark ? scheme.surfaceContainerLow : scheme.surfaceContainerLowest;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20, color: iconForeground),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
