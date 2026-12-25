import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// App-wide state model. Provider exposes this ChangeNotifier to the UI;
/// Hive persists preferences, cart/favorites and cached content locally.
class AppState extends ChangeNotifier {
  AppState({FlutterSecureStorage? secureStorage})
      : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  static const settingsBoxName = 'app_settings';
  static const cacheBoxName = 'cached_content';
  static const cartBoxName = 'cart';
  static const favoritesBoxName = 'favorites';
  static const _accessTokenKey = 'access_token';

  final FlutterSecureStorage _secureStorage;

  late Box<dynamic> _settings;
  late Box<dynamic> _cache;
  late Box<dynamic> _cart;
  late Box<dynamic> _favorites;

  bool _initialized = false;
  bool _isDark = false;
  bool _isOfflineMode = false;
  DateTime? _lastCacheUpdate;

  bool get isInitialized => _initialized;
  bool get isDark => _isDark;
  bool get isOfflineMode => _isOfflineMode;
  DateTime? get lastCacheUpdate => _lastCacheUpdate;

  List<String> get favoriteIds =>
      _favorites.keys.map((key) => key.toString()).toList(growable: false);

  List<String> get cartIds =>
      _cart.keys.map((key) => key.toString()).toList(growable: false);

  List<Map<String, dynamic>> get cachedItems => _cache.values
      .whereType<Map>()
      .map((item) => Map<String, dynamic>.from(item))
      .toList(growable: false);

  Future<void> initialize() async {
    if (_initialized) return;

    _settings = await Hive.openBox<dynamic>(settingsBoxName);
    _cache = await Hive.openBox<dynamic>(cacheBoxName);
    _cart = await Hive.openBox<dynamic>(cartBoxName);
    _favorites = await Hive.openBox<dynamic>(favoritesBoxName);

    _isDark = _settings.get('darkMode', defaultValue: false) as bool;
    _isOfflineMode = _settings.get('offlineMode', defaultValue: false) as bool;
    final cachedAt = _settings.get('lastCacheUpdate');
    if (cachedAt is int) {
      _lastCacheUpdate = DateTime.fromMillisecondsSinceEpoch(cachedAt);
    }

    if (_cache.isEmpty) {
      await cacheItems(const [
        {
          'id': 'creative',
          'title': 'Creative',
          'subtitle': 'Ideas & inspiration',
          'description': 'Explore creative ideas and inspiration.',
        },
        {
          'id': 'technology',
          'title': 'Technology',
          'subtitle': 'Tools & trends',
          'description': 'Discover useful tools and technology trends.',
        },
        {
          'id': 'lifestyle',
          'title': 'Lifestyle',
          'subtitle': 'Everyday stories',
          'description': 'Read stories about everyday life.',
        },
        {
          'id': 'learning',
          'title': 'Learning',
          'subtitle': 'Grow your skills',
          'description': 'Find resources to keep learning.',
        },
        {
          'id': 'featured',
          'title': 'Small ideas, big impact',
          'subtitle': 'Explore how tiny creative habits can shape your day.',
          'description':
              'Great experiences often begin with a simple idea. Explore, experiment and learn from each small step.',
        },
      ]);
    }

    _initialized = true;
    notifyListeners();
  }

  Future<void> setDarkMode(bool value) async {
    _isDark = value;
    await _settings.put('darkMode', value);
    notifyListeners();
  }

  Future<void> toggleFavorite(String itemId) async {
    if (_favorites.containsKey(itemId)) {
      await _favorites.delete(itemId);
    } else {
      await _favorites.put(itemId, true);
    }
    notifyListeners();
  }

  bool isFavorite(String itemId) => _favorites.containsKey(itemId);

  Future<void> toggleCart(String itemId) async {
    if (_cart.containsKey(itemId)) {
      await _cart.delete(itemId);
    } else {
      await _cart.put(itemId, true);
    }
    notifyListeners();
  }

  bool isInCart(String itemId) => _cart.containsKey(itemId);

  /// Cache a complete or partial feed payload for subsequent offline reads.
  /// Each item must contain a stable string `id`.
  Future<void> cacheItems(List<Map<String, dynamic>> items) async {
    for (final item in items) {
      final id = item['id'];
      if (id is! String || id.isEmpty) {
        throw ArgumentError('Every cached item must have a non-empty string id.');
      }
      await _cache.put(id, Map<String, dynamic>.from(item));
    }
    _lastCacheUpdate = DateTime.now();
    await _settings.put(
      'lastCacheUpdate',
      _lastCacheUpdate!.millisecondsSinceEpoch,
    );
    notifyListeners();
  }

  Map<String, dynamic>? cachedItem(String id) {
    final value = _cache.get(id);
    if (value is Map) return Map<String, dynamic>.from(value);
    return null;
  }

  /// Connectivity can be wired to a connectivity package later. This flag
  /// supports an explicit offline/demo state and is persisted for the UI.
  Future<void> setOfflineMode(bool value) async {
    _isOfflineMode = value;
    await _settings.put('offlineMode', value);
    notifyListeners();
  }

  /// Access/refresh tokens must not be stored in ordinary Hive boxes.
  /// flutter_secure_storage uses the platform secure storage facilities.
  Future<void> saveAccessToken(String token) async {
    if (token.trim().isEmpty) {
      await clearAccessToken();
      return;
    }
    await _secureStorage.write(key: _accessTokenKey, value: token);
    notifyListeners();
  }

  Future<String?> readAccessToken() =>
      _secureStorage.read(key: _accessTokenKey);

  Future<void> clearAccessToken() async {
    await _secureStorage.delete(key: _accessTokenKey);
    notifyListeners();
  }

  Future<void> close() async {
    await _settings.close();
    await _cache.close();
    await _cart.close();
    await _favorites.close();
    _initialized = false;
  }
}
