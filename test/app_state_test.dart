import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:task3_flutter/state/app_state.dart';

void main() {
  late Directory tempDir;
  late AppState state;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('task4_hive_test_');
    Hive.init(tempDir.path);
    state = AppState();
    await state.initialize();
  });

  tearDown(() async {
    await state.close();
    await Hive.close();
    await tempDir.delete(recursive: true);
  });

  test('initializes a local cached feed', () {
    expect(state.isInitialized, isTrue);
    expect(state.cachedItems, isNotEmpty);
    expect(state.cachedItem('featured')?['title'], 'Small ideas, big impact');
  });

  test('persists theme, favorites and cart in local boxes', () async {
    await state.setDarkMode(true);
    await state.toggleFavorite('creative');
    await state.toggleCart('featured');

    expect(state.isDark, isTrue);
    expect(state.isFavorite('creative'), isTrue);
    expect(state.isInCart('featured'), isTrue);

    await state.close();
    state = AppState();
    await state.initialize();

    expect(state.isDark, isTrue);
    expect(state.isFavorite('creative'), isTrue);
    expect(state.isInCart('featured'), isTrue);
  });

  test('cached items can be updated and read by id', () async {
    await state.cacheItems([
      {
        'id': 'test-item',
        'title': 'Offline test item',
        'subtitle': 'Stored locally',
      },
    ]);

    expect(state.cachedItem('test-item')?['title'], 'Offline test item');
    expect(state.lastCacheUpdate, isNotNull);
  });

  test('rejects cached records without a stable id', () async {
    await expectLater(
      state.cacheItems([
        {'title': 'Missing ID'},
      ]),
      throwsArgumentError,
    );
  });
}
