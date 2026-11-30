import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:people_book/models/people_page.dart';
import 'package:people_book/models/person.dart';

void main() {
  test('parses fixture with String postcode and double coordinates', () {
    final raw = File('test/fixtures/people.json').readAsStringSync();
    final page = PeoplePage.fromJson(jsonDecode(raw) as Map<String, dynamic>);

    expect(page.people.length, 3);
    expect(page.people.first.postcode, isA<String>());
    expect(page.people.first.latitude, isA<double>());
    expect(page.people.first.longitude, isA<double>());
  });

  test('handles numeric postcode and null id.value without crashing', () {
    final jsonMap = {
      'name': {'first': 'Grace', 'last': 'Hopper'},
      'location': {
        'city': 'New York',
        'country': 'United States',
        'postcode': 12345,
        'coordinates': {'latitude': '40.7128', 'longitude': '-74.0060'},
      },
      'email': 'grace@example.com',
      'login': {'uuid': 'uuid-grace'},
      'dob': {'date': '1906-12-09T00:00:00.000Z', 'age': 85},
      'phone': '555-0199',
      'id': {'name': 'SSN', 'value': null},
      'picture': {
        'thumbnail': 'https://example.com/thumb.jpg',
        'large': 'https://example.com/large.jpg',
      },
      'nat': 'US',
    };

    final person = Person.fromJson(jsonMap);
    expect(person.postcode, '12345');
    expect(person.idValue, isNull);
  });
}