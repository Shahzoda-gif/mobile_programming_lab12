import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:people_book/cubit/favourites_cubit.dart';
import 'package:people_book/data/favourites_store.dart';
import 'package:people_book/models/people_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final fixture = File('test/fixtures/people.json').readAsStringSync();
  final samplePeople = PeoplePage.fromJson(
    jsonDecode(fixture) as Map<String, dynamic>,
  ).people;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('FavouritesCubit toggles and persists favourite people', () async {
    final store = FavouritesStore();
    final cubit = FavouritesCubit(store);
    final person = samplePeople.first;

    expect(cubit.isFavourite(person.uuid), isFalse);

    await cubit.toggle(person);
    expect(cubit.isFavourite(person.uuid), isTrue);
    expect(cubit.state.length, 1);

    final reloaded = await FavouritesStore().load();
    expect(reloaded.length, 1);
    expect(reloaded.first.uuid, person.uuid);
    expect(reloaded.first.fullName, person.fullName);

    await cubit.toggle(person);
    expect(cubit.isFavourite(person.uuid), isFalse);
    expect(cubit.state, isEmpty);

    await cubit.close();
  });
}