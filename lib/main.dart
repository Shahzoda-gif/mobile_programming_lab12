import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/favourites_cubit.dart';
import 'cubit/people_cubit.dart';
import 'cubit/settings_cubit.dart';
import 'data/favourites_store.dart';
import 'data/people_api.dart';
import 'data/settings_store.dart';
import 'models/person.dart';
import 'screens/people_list_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settingsStore = SettingsStore();
  final favouritesStore = FavouritesStore();
  final initialSettings = await settingsStore.load();
  final initialFavourites = await favouritesStore.load();

  runApp(
    PeopleBookApp(
      settingsStore: settingsStore,
      favouritesStore: favouritesStore,
      initialSettings: initialSettings,
      initialFavourites: initialFavourites,
    ),
  );
}

class PeopleBookApp extends StatelessWidget {
  const PeopleBookApp({
    super.key,
    required this.settingsStore,
    required this.favouritesStore,
    required this.initialSettings,
    required this.initialFavourites,
  });

  final SettingsStore settingsStore;
  final FavouritesStore favouritesStore;
  final SettingsData initialSettings;
  final List<Person> initialFavourites;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<PeopleApi>(create: (_) => PeopleApi()),
        RepositoryProvider<SettingsStore>.value(value: settingsStore),
        RepositoryProvider<FavouritesStore>.value(value: favouritesStore),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<SettingsCubit>(
            create: (_) => SettingsCubit(settingsStore)..setInitial(initialSettings),
          ),
          BlocProvider<FavouritesCubit>(
            create: (_) => FavouritesCubit(favouritesStore)..setInitial(initialFavourites),
          ),
          BlocProvider<PeopleCubit>(
            create: (context) => PeopleCubit(context.read<PeopleApi>())
              ..load(
                seed: initialSettings.seed,
                results: initialSettings.results,
                nats: initialSettings.nats,
              ),
          ),
        ],
        child: MaterialApp(
          title: 'People Book',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
            useMaterial3: true,
          ),
          home: const PeopleListScreen(),
        ),
      ),
    );
  }
}