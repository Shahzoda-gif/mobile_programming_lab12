import 'package:flutter/material.dart';
import '../models/person.dart';

class PersonDetailsScreen extends StatelessWidget {
  const PersonDetailsScreen({super.key, required this.person});

  final Person person;

  @override
  Widget build(BuildContext context) {
    final formattedDate =
        '${person.birthday.year}-${person.birthday.month.toString().padLeft(2, '0')}-${person.birthday.day.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(title: Text(person.fullName)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: ClipOval(
              child: SizedBox(
                width: 120,
                height: 120,
                child: Image.network(
                  person.picture,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const ColoredBox(
                    color: Color(0xFFE0E0E0),
                    child: Icon(Icons.person, size: 60),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              person.fullName,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 24),
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Email'),
            subtitle: Text(person.email),
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text('Phone'),
            subtitle: Text(person.phone),
          ),
          ListTile(
            leading: const Icon(Icons.location_on),
            title: const Text('Address'),
            subtitle: Text(
              '${person.city}, ${person.country} (${person.postcode}) · ${person.nat}',
            ),
          ),
          ListTile(
            leading: const Icon(Icons.cake),
            title: const Text('Birthday'),
            subtitle: Text('$formattedDate (Age ${person.age})'),
          ),
          ListTile(
            leading: const Icon(Icons.explore),
            title: const Text('Coordinates'),
            subtitle: Text('${person.latitude}, ${person.longitude}'),
          ),
        ],
      ),
    );
  }
}