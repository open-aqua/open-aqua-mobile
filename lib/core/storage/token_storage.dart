import 'package:shared_preferences/shared_preferences.dart';

/// Persists JWT tokens using [SharedPreferences].
///
/// Stores the access token, refresh token, and expiration timestamp
/// so the user session can survive app restarts.
class TokenStorage {
  static const _keyAccessToken = 'access_token';
  static const _keyRefreshToken = 'refresh_token';
  static const _keyExpiresAt = 'expires_at';

  /// Saves authentication tokens and computes expiration time.
  ///
  /// [accessToken] - The JWT access token.
  /// [refreshToken] - The JWT refresh token.
  /// [expiresIn] - Duration string from the server (e.g. "15m").
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required String expiresIn,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final expiresAt = DateTime.now()
        .add(_parseDuration(expiresIn))
        .toIso8601String();

    await Future.wait([
      prefs.setString(_keyAccessToken, accessToken),
      prefs.setString(_keyRefreshToken, refreshToken),
      prefs.setString(_keyExpiresAt, expiresAt),
    ]);
  }

  /// Returns the stored access token, or `null` if not present.
  Future<String?> getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyAccessToken);
  }

  /// Returns the stored refresh token, or `null` if not present.
  Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyRefreshToken);
  }

  /// Returns `true` if a non-null access token exists in storage.
  Future<bool> hasToken() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  /// Removes all stored tokens, effectively logging the user out.
  Future<void> clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.remove(_keyAccessToken),
      prefs.remove(_keyRefreshToken),
      prefs.remove(_keyExpiresAt),
    ]);
  }

  /// Parses a duration string like "15m", "1h", "7d" into a [Duration].
  Duration _parseDuration(String expiresIn) {
    final value = int.tryParse(expiresIn.replaceAll(RegExp(r'[^0-9]'), ''));
    if (value == null) return const Duration(minutes: 15);

    if (expiresIn.contains('d')) return Duration(days: value);
    if (expiresIn.contains('h')) return Duration(hours: value);
    if (expiresIn.contains('s')) return Duration(seconds: value);
    // Default: minutes
    return Duration(minutes: value);
  }
}
