import 'package:flutter/material.dart';
import '../models/person.dart';

class PersonTile extends StatelessWidget {
  const PersonTile({
    super.key,
    required this.person,
    required this.onTap,
  });

  final Person person;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: ClipOval(
        child: SizedBox(
          width: 48,
          height: 48,
          child: Image.network(
            person.thumbnail,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const ColoredBox(
              color: Color(0xFFE0E0E0),
              child: Icon(Icons.person),
            ),
          ),
        ),
      ),
      title: Text(person.fullName),
      subtitle: Text('${person.city}, ${person.country} · ${person.nat}'),
    );
  }
}