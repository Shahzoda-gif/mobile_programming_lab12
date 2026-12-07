import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/favourites_cubit.dart';
import '../models/person.dart';
import '../widgets/person_tile.dart';
import 'person_details_screen.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favourites'),
      ),
      body: BlocBuilder<FavouritesCubit, List<Person>>(
        builder: (context, favourites) {
          if (favourites.isEmpty) {
            return const Center(
              child: Text('No favourites yet. Tap the heart on a person to save them.'),
            );
          }

          return ListView.separated(
            itemCount: favourites.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final person = favourites[index];
              return PersonTile(
                person: person,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => PersonDetailsScreen(person: person),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}