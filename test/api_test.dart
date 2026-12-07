import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:people_book/data/people_api.dart';

void main() {
  test('throws ApiException when body contains error key', () async {
    final client = MockClient(
      (_) async => http.Response('{"error": "down"}', 200),
    );
    final api = PeopleApi(client: client);

    await expectLater(
      () => api.getPeople(seed: 'lab12'),
      throwsA(isA<ApiException>()),
    );
  });

  test('throws ApiException when response structure is malformed', () async {
    final client = MockClient(
      (_) async => http.Response(
        '{"results":[{}],"info":{"seed":"lab12","page":1}}',
        200,
      ),
    );
    final api = PeopleApi(client: client);

    await expectLater(
      () => api.getPeople(seed: 'lab12'),
      throwsA(isA<ApiException>()),
    );
  });

  test('throws ApiException when a person field has an invalid format',
      () async {
    final person = {
      'name': {'first': 'Grace', 'last': 'Hopper'},
      'location': {
        'city': 'New York',
        'country': 'United States',
        'postcode': '10001',
        'coordinates': {'latitude': '40.7', 'longitude': '-74.0'},
      },
      'email': 'grace@example.com',
      'phone': '555-0199',
      'login': {'uuid': 'uuid-grace'},
      'dob': {'date': 'not-a-date', 'age': 85},
      'id': {'value': null},
      'picture': {
        'thumbnail': 'https://example.com/thumb.jpg',
        'large': 'https://example.com/large.jpg',
      },
      'nat': 'US',
    };
    final client = MockClient(
      (_) async => http.Response(
        jsonEncode({
          'results': [person],
          'info': {'seed': 'lab12', 'page': 1},
        }),
        200,
      ),
    );
    final api = PeopleApi(client: client);

    await expectLater(
      () => api.getPeople(seed: 'lab12'),
      throwsA(isA<ApiException>()),
    );
  });
}