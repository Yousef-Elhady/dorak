import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

enum OnboardingStatus { unknown, unseen, seen }

abstract interface class OnboardingStorage {
  Future<bool> hasSeenOnboarding();
  Future<void> setSeenOnboarding(bool seen);
}

class SecureOnboardingStorage implements OnboardingStorage {
  SecureOnboardingStorage({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  static const String _seenKey = 'has_seen_onboarding';
  final FlutterSecureStorage _storage;

  @override
  Future<bool> hasSeenOnboarding() async {
    try {
      final raw = await _storage.read(key: _seenKey);
      return raw == 'true';
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<void> setSeenOnboarding(bool seen) async {
    try {
      if (seen) {
        await _storage.write(key: _seenKey, value: 'true');
      } else {
        await _storage.delete(key: _seenKey);
      }
    } on MissingPluginException {
      // No-op in headless widget tests without platform channels.
    } on PlatformException {
      // Ignore storage write failure so user is not blocked on onboarding.
    }
  }
}

class InMemoryOnboardingStorage implements OnboardingStorage {
  InMemoryOnboardingStorage({bool initialSeen = false}) : _seen = initialSeen;

  bool _seen;

  @override
  Future<bool> hasSeenOnboarding() async => _seen;

  @override
  Future<void> setSeenOnboarding(bool seen) async {
    _seen = seen;
  }
}

final onboardingStorageProvider = Provider<OnboardingStorage>(
  (ref) => SecureOnboardingStorage(),
);

final onboardingStatusListenableProvider =
    Provider<ValueNotifier<OnboardingStatus>>((ref) {
  final notifier = ValueNotifier<OnboardingStatus>(OnboardingStatus.unknown);
  ref.onDispose(notifier.dispose);
  return notifier;
});

final onboardingControllerProvider =
    AsyncNotifierProvider<OnboardingController, bool>(
  OnboardingController.new,
);

class OnboardingController extends AsyncNotifier<bool> {
  @override
  Future<bool> build() async {
    final storage = ref.watch(onboardingStorageProvider);
    final statusNotifier = ref.watch(onboardingStatusListenableProvider);

    final seen = await storage.hasSeenOnboarding();
    statusNotifier.value =
        seen ? OnboardingStatus.seen : OnboardingStatus.unseen;
    return seen;
  }

  Future<void> completeOnboarding() async {
    ref.read(onboardingStatusListenableProvider).value = OnboardingStatus.seen;
    state = const AsyncData(true);
    await ref.read(onboardingStorageProvider).setSeenOnboarding(true);
  }

  Future<void> resetOnboarding() async {
    ref.read(onboardingStatusListenableProvider).value =
        OnboardingStatus.unseen;
    state = const AsyncData(false);
    await ref.read(onboardingStorageProvider).setSeenOnboarding(false);
  }
}
