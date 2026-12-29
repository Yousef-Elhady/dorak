import 'package:material_ui/material_ui.dart';

/// Semantic payment status colors (`paid`, `pending`) from `DESIGN.md`.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors({
    required this.paid,
    required this.onPaid,
    required this.paidContainer,
    required this.onPaidContainer,
    required this.pending,
    required this.onPending,
    required this.pendingContainer,
    required this.onPendingContainer,
  });

  final Color paid;
  final Color onPaid;
  final Color paidContainer;
  final Color onPaidContainer;
  final Color pending;
  final Color onPending;
  final Color pendingContainer;
  final Color onPendingContainer;

  static const StatusColors light = StatusColors(
    paid: Color(0xFF006D3A),
    onPaid: Color(0xFFFFFFFF),
    paidContainer: Color(0xFF98F7B4),
    onPaidContainer: Color(0xFF00210E),
    pending: Color(0xFF8A5100),
    onPending: Color(0xFFFFFFFF),
    pendingContainer: Color(0xFFFFDCBD),
    onPendingContainer: Color(0xFF2C1600),
  );

  static const StatusColors dark = StatusColors(
    paid: Color(0xFF7DDA9A),
    onPaid: Color(0xFF00391C),
    paidContainer: Color(0xFF00522B),
    onPaidContainer: Color(0xFF98F7B4),
    pending: Color(0xFFFFB86D),
    onPending: Color(0xFF492900),
    pendingContainer: Color(0xFF683C00),
    onPendingContainer: Color(0xFFFFDCBD),
  );

  @override
  StatusColors copyWith({
    Color? paid,
    Color? onPaid,
    Color? paidContainer,
    Color? onPaidContainer,
    Color? pending,
    Color? onPending,
    Color? pendingContainer,
    Color? onPendingContainer,
  }) {
    return StatusColors(
      paid: paid ?? this.paid,
      onPaid: onPaid ?? this.onPaid,
      paidContainer: paidContainer ?? this.paidContainer,
      onPaidContainer: onPaidContainer ?? this.onPaidContainer,
      pending: pending ?? this.pending,
      onPending: onPending ?? this.onPending,
      pendingContainer: pendingContainer ?? this.pendingContainer,
      onPendingContainer: onPendingContainer ?? this.onPendingContainer,
    );
  }

  @override
  StatusColors lerp(ThemeExtension<StatusColors>? other, double t) {
    if (other is! StatusColors) return this;
    return StatusColors(
      paid: Color.lerp(paid, other.paid, t)!,
      onPaid: Color.lerp(onPaid, other.onPaid, t)!,
      paidContainer: Color.lerp(paidContainer, other.paidContainer, t)!,
      onPaidContainer: Color.lerp(onPaidContainer, other.onPaidContainer, t)!,
      pending: Color.lerp(pending, other.pending, t)!,
      onPending: Color.lerp(onPending, other.onPending, t)!,
      pendingContainer:
          Color.lerp(pendingContainer, other.pendingContainer, t)!,
      onPendingContainer:
          Color.lerp(onPendingContainer, other.onPendingContainer, t)!,
    );
  }
}
