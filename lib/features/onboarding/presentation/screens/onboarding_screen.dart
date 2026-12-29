import 'package:dorak/core/constants/app_constants.dart';
import 'package:dorak/core/constants/asset_paths.dart';
import 'package:dorak/core/l10n/l10n_extension.dart';
import 'package:dorak/core/router/app_router.dart';
import 'package:dorak/core/theme/theme_provider.dart';
import 'package:dorak/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:dorak/features/onboarding/presentation/widgets/onboarding_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({
    super.key,
    this.circleIconImage = const AssetImage(AssetPaths.appIcon),
  });

  /// Image displayed on the "Family Circle" (`جمعية العائلة`) preview card.
  /// Defaults to the bundled Dorak app icon (`AssetImage`), and also accepts
  /// a `NetworkImage` or any custom `ImageProvider`.
  final ImageProvider circleIconImage;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const Duration _pageTransitionDuration = Duration(milliseconds: 220);
  static const Curve _pageTransitionCurve = Curves.easeOutCubic;

  late final PageController _pageController;
  int _currentStep = 0;

  bool get _isLastStep => _currentStep == AppConstants.onboardingStepCount - 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToStep(int index) {
    if (index < 0 || index >= AppConstants.onboardingStepCount) return;
    _pageController.animateToPage(
      index,
      duration: _pageTransitionDuration,
      curve: _pageTransitionCurve,
    );
  }

  Future<void> _finishAndGo(String targetRoute) async {
    await ref.read(onboardingControllerProvider.notifier).completeOnboarding();
    if (!mounted) return;
    context.go(targetRoute);
  }

  void _handlePrimaryAction() {
    if (!_isLastStep) {
      _goToStep(_currentStep + 1);
    } else {
      _finishAndGo(AppRoutes.signUp);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final locale = ref.watch(appLocaleProvider);
    final isDark = scheme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: scheme.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxMobileContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.pageHorizontalMargin,
                vertical: 20,
              ),
              child: Column(
                children: [
                  _OnboardingTopBar(
                    currentStep: _currentStep,
                    isLastStep: _isLastStep,
                    isDark: isDark,
                    onBack: () => _goToStep(_currentStep - 1),
                    onSkip: () => _finishAndGo(AppRoutes.signIn),
                    onToggleLanguage: () =>
                        ref.read(appLocaleProvider.notifier).toggle(),
                    onToggleTheme: () => ref
                        .read(themeModeProvider.notifier)
                        .toggle(scheme.brightness),
                  ),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() => _currentStep = index);
                      },
                      children: [
                        OnboardingPage(
                          key: const Key('onboarding_step_1'),
                          topControl: OnboardingLanguageSegmentedControl(
                            isArabicSelected: locale.languageCode == 'ar',
                            onSelectLanguageCode: (code) => ref
                                .read(appLocaleProvider.notifier)
                                .setLanguageCode(code),
                          ),
                          heroCard: FamilyCirclePreviewCard(
                            circleIconImage: widget.circleIconImage,
                          ),
                          headline: l10n.onboardingStep1Headline,
                          body: l10n.onboardingStep1Body,
                        ),
                        OnboardingPage(
                          key: const Key('onboarding_step_2'),
                          heroCard: const PaymentTrackingPreviewCard(),
                          headline: l10n.onboardingStep2Headline,
                          body: l10n.onboardingStep2Body,
                        ),
                        OnboardingPage(
                          key: const Key('onboarding_step_3'),
                          heroCard: const RemindersPreviewCard(),
                          headline: l10n.onboardingStep3Headline,
                          body: l10n.onboardingStep3Body,
                        ),
                      ],
                    ),
                  ),
                  _OnboardingFooter(
                    currentStep: _currentStep,
                    isLastStep: _isLastStep,
                    primaryLabel: _isLastStep
                        ? l10n.onboardingCreateAccountCta
                        : l10n.next,
                    signInPrompt: l10n.onboardingSignInPrompt,
                    textTheme: textTheme,
                    scheme: scheme,
                    onDotTap: _goToStep,
                    onPrimaryPressed: _handlePrimaryAction,
                    onSignInPressed: () => _finishAndGo(AppRoutes.signIn),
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

class _OnboardingTopBar extends StatelessWidget {
  const _OnboardingTopBar({
    required this.currentStep,
    required this.isLastStep,
    required this.isDark,
    required this.onBack,
    required this.onSkip,
    required this.onToggleLanguage,
    required this.onToggleTheme,
  });

  final int currentStep;
  final bool isLastStep;
  final bool isDark;
  final VoidCallback onBack;
  final VoidCallback onSkip;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (currentStep > 0) ...[
                _CircularOutlineIconButton(
                  key: const Key('onboarding_back_button'),
                  icon: Icons.arrow_back,
                  tooltip: l10n.back,
                  onPressed: onBack,
                ),
                if (!isLastStep) const SizedBox(width: 4),
              ],
              if (!isLastStep)
                Flexible(
                  child: TextButton(
                    key: const Key('onboarding_skip_button'),
                    onPressed: onSkip,
                    style: TextButton.styleFrom(
                      foregroundColor: scheme.onSurfaceVariant,
                    ),
                    child: Text(
                      l10n.skip,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Material(
              color: scheme.surfaceContainerLow,
              shape: StadiumBorder(
                side: BorderSide(color: scheme.outlineVariant),
              ),
              child: InkWell(
                key: const Key('onboarding_header_lang_toggle'),
                onTap: onToggleLanguage,
                customBorder: const StadiumBorder(),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.translate,
                          size: 18,
                          color: scheme.onSurface,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          l10n.switchLanguageLabel,
                          style: textTheme.labelMedium?.copyWith(
                            color: scheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            _CircularOutlineIconButton(
              key: const Key('onboarding_theme_toggle'),
              icon: isDark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
              tooltip: l10n.toggleThemeTooltip,
              onPressed: onToggleTheme,
            ),
          ],
        ),
      ],
    );
  }
}

class _CircularOutlineIconButton extends StatelessWidget {
  const _CircularOutlineIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: scheme.surfaceContainerLow,
        shape: CircleBorder(
          side: BorderSide(color: scheme.outlineVariant),
        ),
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 48,
            height: 48,
            child: Icon(icon, size: 22, color: scheme.onSurface),
          ),
        ),
      ),
    );
  }
}

class _OnboardingFooter extends StatelessWidget {
  const _OnboardingFooter({
    required this.currentStep,
    required this.isLastStep,
    required this.primaryLabel,
    required this.signInPrompt,
    required this.textTheme,
    required this.scheme,
    required this.onDotTap,
    required this.onPrimaryPressed,
    required this.onSignInPressed,
  });

  final int currentStep;
  final bool isLastStep;
  final String primaryLabel;
  final String signInPrompt;
  final TextTheme textTheme;
  final ColorScheme scheme;
  final ValueChanged<int> onDotTap;
  final VoidCallback onPrimaryPressed;
  final VoidCallback onSignInPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(AppConstants.onboardingStepCount, (index) {
            final isActive = index == currentStep;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                key: Key('onboarding_dot_$index'),
                behavior: HitTestBehavior.opaque,
                onTap: () => onDotTap(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    height: 12,
                    width: isActive ? 32 : 12,
                    decoration: BoxDecoration(
                      color: isActive ? scheme.primary : scheme.outlineVariant,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            key: const Key('onboarding_primary_cta'),
            onPressed: onPrimaryPressed,
            style: FilledButton.styleFrom(
              backgroundColor: scheme.secondaryContainer,
              foregroundColor: scheme.onSecondaryContainer,
              minimumSize: const Size.fromHeight(56),
              shape: const StadiumBorder(),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  primaryLabel,
                  style: textTheme.labelLarge?.copyWith(
                    color: scheme.onSecondaryContainer,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward,
                  size: 22,
                  color: scheme.onSecondaryContainer,
                ),
              ],
            ),
          ),
        ),
        if (isLastStep) ...[
          const SizedBox(height: 8),
          TextButton(
            key: const Key('onboarding_sign_in_link'),
            onPressed: onSignInPressed,
            style: TextButton.styleFrom(
              foregroundColor: scheme.primary,
              minimumSize: const Size(48, 48),
            ),
            child: Text(
              signInPrompt,
              textAlign: TextAlign.center,
              style: textTheme.labelLarge?.copyWith(
                color: scheme.primary,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
