import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/favourites_cubit.dart';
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
    final isFav = context.select<FavouritesCubit, bool>(
      (cubit) => cubit.isFavourite(person.uuid),
    );

    return ListTile(
      onTap: onTap,
      leading: ClipOval(
        child: SizedBox(
          width: 48,
          height: 48,
          child: Image.network(
            person.thumbnail,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const ColoredBox(
              color: Color(0xFFE0E0E0),
              child: Icon(Icons.person),
            ),
          ),
        ),
      ),
      title: Text(person.fullName),
      subtitle: Text('${person.city}, ${person.country} · ${person.nat}'),
      trailing: IconButton(
        icon: Icon(
          isFav ? Icons.favorite : Icons.favorite_border,
          color: isFav ? Colors.red : null,
        ),
        tooltip: isFav ? 'Remove from favourites' : 'Add to favourites',
        onPressed: () => context.read<FavouritesCubit>().toggle(person),
      ),
    );
  }
}