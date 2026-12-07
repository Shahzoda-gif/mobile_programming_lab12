import 'dart:convert';
import 'dart:io';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:people_book/cubit/people_cubit.dart';
import 'package:people_book/data/people_api.dart';

void main() {
  final fixture = File('test/fixtures/people.json').readAsStringSync();

 blocTest<PeopleCubit, PeopleState>(
    'appends next page when loadMore() succeeds',
    build: () {
      final client = MockClient(
        (_) async => http.Response.bytes(utf8.encode(fixture), 200),
      );
      return PeopleCubit(PeopleApi(client: client));
    },
    act: (cubit) async {
      await cubit.load();
      await cubit.loadMore();
    },
    expect: () => [
      isA<PeopleLoading>(),
      isA<PeopleLoaded>()
          .having((s) => s.people.length, 'people.length', 3)
          .having((s) => s.loadingMore, 'loadingMore', false),
      isA<PeopleLoaded>()
          .having((s) => s.people.length, 'people.length', 3)
          .having((s) => s.loadingMore, 'loadingMore', true),
      isA<PeopleLoaded>()
          .having((s) => s.people.length, 'people.length', 6)
          .having((s) => s.loadingMore, 'loadingMore', false),
    ],
  );
}