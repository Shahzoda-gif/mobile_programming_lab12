import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:people_book/cubit/people_cubit.dart';
import 'package:people_book/cubit/settings_cubit.dart';
import 'package:people_book/data/people_api.dart';
import 'package:people_book/data/settings_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final fixture = File('test/fixtures/people.json').readAsStringSync();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('SettingsStore returns defaults when preferences are empty', () async {
    final store = SettingsStore();
    final loaded = await store.load();

    expect(loaded.seed, 'lab12');
    expect(loaded.results, 20);
    expect(loaded.nats, isEmpty);
  });

  test('SettingsCubit saves and reloads persisted settings', () async {
    final store = SettingsStore();
    final cubit = SettingsCubit(store);

    await cubit.saveSettings(
      seed: 'custom_seed',
      results: 50,
      nats: ['US', 'GB'],
    );

    expect(cubit.state.seed, 'custom_seed');
    expect(cubit.state.results, 50);
    expect(cubit.state.nats, ['US', 'GB']);

    final reloadedStore = SettingsStore();
    final reloaded = await reloadedStore.load();
    expect(reloaded.seed, 'custom_seed');
    expect(reloaded.results, 50);
    expect(reloaded.nats, ['US', 'GB']);

    await cubit.close();
  });

  test('PeopleCubit reloads with updated seed, results, and nats', () async {
    Uri? lastUri;
    final client = MockClient((request) async {
      lastUri = request.url;
      return http.Response.bytes(utf8.encode(fixture), 200);
    });

    final peopleCubit = PeopleCubit(PeopleApi(client: client));
    await peopleCubit.load(
      seed: 'new_seed',
      results: 10,
      nats: ['BR', 'FR'],
    );

    expect(peopleCubit.state, isA<PeopleLoaded>());
    expect(lastUri?.queryParameters['seed'], 'new_seed');
    expect(lastUri?.queryParameters['results'], '10');
    expect(lastUri?.queryParameters['nat'], 'BR,FR');

    await peopleCubit.close();
  });
}