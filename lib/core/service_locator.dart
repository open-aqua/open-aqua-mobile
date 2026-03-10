import 'storage/token_storage.dart';

/// Simple singleton service locator for dependency injection.
///
/// Lazily creates and caches service instances. Avoids the overhead
/// of third-party DI frameworks while keeping testability via [reset].
class ServiceLocator {
  ServiceLocator._();

  static final ServiceLocator _instance = ServiceLocator._();

  /// Returns the global [ServiceLocator] singleton.
  static ServiceLocator get instance => _instance;

  // ── Cached instances ──────────────────────────────────────

  TokenStorage? _tokenStorage;

  /// Returns the singleton [TokenStorage] instance.
  TokenStorage get tokenStorage => _tokenStorage ??= TokenStorage();

  /// Resets all cached instances. Useful for testing.
  void reset() {
    _tokenStorage = null;
  }
}
