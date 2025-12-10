// lib/src/utils/cache.dart
import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Generic cache interface
abstract class Cache<T> {
  /// Save [value] at [key]. Optional [ttl] (time-to-live).
  Future<void> set(String key, T value, {Duration? ttl});

  /// Get value for [key]. Returns null if not found or expired.
  Future<T?> get(String key);

  /// Remove entry for [key].
  Future<void> remove(String key);

  /// Clear all entries in the cache.
  Future<void> clear();
}

/// Internal representation for in-memory cache items
class _CacheItem<T> {
  final T value;
  final DateTime? expiry;

  _CacheItem({required this.value, this.expiry});

  bool get isExpired => expiry != null && DateTime.now().isAfter(expiry!);
}

/// Simple in-memory cache with optional TTL support.
/// Good for SDK-level ephemeral caching.
class MemoryCache<T> implements Cache<T> {
  final Map<String, _CacheItem<T>> _store = {};

  /// Optionally provide a periodic cleaner interval to remove expired items.
  Timer? _cleaner;

  MemoryCache({Duration? cleanerInterval}) {
    if (cleanerInterval != null) {
      _cleaner = Timer.periodic(cleanerInterval, (_) => _cleanup());
    }
  }

  @override
  Future<void> set(String key, T value, {Duration? ttl}) async {
    DateTime? expiry;
    if (ttl != null) expiry = DateTime.now().add(ttl);
    _store[key] = _CacheItem(value: value, expiry: expiry);
  }

  @override
  Future<T?> get(String key) async {
    final item = _store[key];
    if (item == null) return null;
    if (item.isExpired) {
      _store.remove(key);
      return null;
    }
    return item.value;
  }

  @override
  Future<void> remove(String key) async {
    _store.remove(key);
  }

  @override
  Future<void> clear() async {
    _store.clear();
  }

  void _cleanup() {
    final now = DateTime.now();
    final expiredKeys = <String>[];
    _store.forEach((k, v) {
      if (v.expiry != null && now.isAfter(v.expiry!)) expiredKeys.add(k);
    });
    for (final k in expiredKeys) {
      _store.remove(k);
    }
  }

  /// Dispose the cleaner timer (if used)
  void dispose() {
    _cleaner?.cancel();
  }
}

/// Persistent cache backed by SharedPreferences.
/// Because SharedPreferences only stores primitives/strings,
/// values are stored as JSON with an expiry field.
///
/// You must provide:
///  - [toEncodable]: T -> String (JSON string or primitive string)
///  - [fromDecodable]: String -> T
class PersistentCache<T> implements Cache<T> {
  final SharedPreferences _prefs;
  final String _namespace;
  final String Function(T value) toEncodable;
  final T Function(String raw) fromDecodable;

  PersistentCache._(
    this._prefs, {
    required String namespace,
    required this.toEncodable,
    required this.fromDecodable,
  }) : _namespace = namespace;

  /// Async factory to get an instance
  static Future<PersistentCache<T>> getInstance<T>({
    String namespace = 'storebounty_cache',
    required String Function(T value) toEncodable,
    required T Function(String raw) fromDecodable,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    return PersistentCache._(
      prefs,
      namespace: namespace,
      toEncodable: toEncodable,
      fromDecodable: fromDecodable,
    );
  }

  String _key(String key) => '$_namespace::$key';

  @override
  Future<void> set(String key, T value, {Duration? ttl}) async {
    final expiry = ttl != null ? DateTime.now().add(ttl).toUtc().toIso8601String() : null;

    final envelope = <String, dynamic>{
      'v': toEncodable(value),
      'expiry': expiry,
    };

    final jsonStr = jsonEncode(envelope);
    await _prefs.setString(_key(key), jsonStr);
  }

  @override
  Future<T?> get(String key) async {
    final jsonStr = _prefs.getString(_key(key));
    if (jsonStr == null) return null;

    try {
      final Map<String, dynamic> envelope = jsonDecode(jsonStr);
      final expiryRaw = envelope['expiry'] as String?;
      if (expiryRaw != null) {
        final expiry = DateTime.parse(expiryRaw).toUtc();
        if (DateTime.now().toUtc().isAfter(expiry)) {
          await remove(key);
          return null;
        }
      }

      final rawVal = envelope['v'];
      if (rawVal == null) return null;

      // If the stored v is itself a JSON string and fromDecodable expects that,
      // pass it directly. We assume toEncodable produced a String.
      if (rawVal is String) {
        return fromDecodable(rawVal);
      } else {
        // If the stored 'v' is a primitive stored as JSON, convert to string:
        return fromDecodable(jsonEncode(rawVal));
      }
    } catch (e) {
      // If decoding fails, remove the corrupt entry.
      await remove(key);
      return null;
    }
  }

  @override
  Future<void> remove(String key) async {
    await _prefs.remove(_key(key));
  }

  @override
  Future<void> clear() async {
    final keys = _prefs.getKeys().where((k) => k.startsWith('$_namespace::')).toList();
    for (final k in keys) {
      await _prefs.remove(k);
    }
  }
}
