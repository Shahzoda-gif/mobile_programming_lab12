class Person {
  const Person({
    required this.uuid,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.city,
    required this.country,
    required this.postcode,
    required this.nat,
    required this.age,
    required this.birthday,
    required this.latitude,
    required this.longitude,
    this.idValue,
    required this.thumbnail,
    required this.picture,
  });

  final String uuid;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String city;
  final String country;
  final String postcode;
  final String nat;
  final int age;
  final DateTime birthday;
  final double latitude;
  final double longitude;
  final String? idValue;
  final String thumbnail;
  final String picture;

  String get fullName => '$firstName $lastName';

  factory Person.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as Map<String, dynamic>;
    final location = json['location'] as Map<String, dynamic>;
    final coordinates = location['coordinates'] as Map<String, dynamic>;
    final dob = json['dob'] as Map<String, dynamic>;
    final id = json['id'] as Map<String, dynamic>?;
    final picture = json['picture'] as Map<String, dynamic>;

    return Person(
      uuid: (json['login'] as Map<String, dynamic>)['uuid'] as String,
      firstName: name['first'] as String,
      lastName: name['last'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      city: location['city'] as String,
      country: location['country'] as String,
      postcode: location['postcode'].toString(),
      nat: json['nat'] as String,
      age: dob['age'] as int,
      birthday: DateTime.parse(dob['date'] as String),
      latitude: double.parse(coordinates['latitude'].toString()),
      longitude: double.parse(coordinates['longitude'].toString()),
      idValue: id?['value'] as String?,
      thumbnail: picture['thumbnail'] as String,
      picture: picture['large'] as String,
    );
  }

  Map<String, dynamic> toStoredJson() => {
        'uuid': uuid,
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'phone': phone,
        'city': city,
        'country': country,
        'postcode': postcode,
        'nat': nat,
        'birthday': birthday.toIso8601String(),
        'age': age,
        'latitude': latitude,
        'longitude': longitude,
        'idValue': idValue,
        'picture': picture,
        'thumbnail': thumbnail,
      };

  factory Person.fromStoredJson(Map<String, dynamic> json) {
    return Person(
      uuid: json['uuid'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      city: json['city'] as String,
      country: json['country'] as String,
      postcode: json['postcode'] as String,
      nat: json['nat'] as String,
      birthday: DateTime.parse(json['birthday'] as String),
      age: (json['age'] as num).toInt(),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      idValue: json['idValue'] as String?,
      picture: json['picture'] as String,
      thumbnail: json['thumbnail'] as String,
    );
  }
}