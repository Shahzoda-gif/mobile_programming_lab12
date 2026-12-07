import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/people_cubit.dart';
import 'cubit/settings_cubit.dart';
import 'data/people_api.dart';
import 'data/settings_store.dart';
import 'screens/people_list_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settingsStore = SettingsStore();
  final initialSettings = await settingsStore.load();

  runApp(
    PeopleBookApp(
      settingsStore: settingsStore,
      initialSettings: initialSettings,
    ),
  );
}

class PeopleBookApp extends StatelessWidget {
  const PeopleBookApp({
    super.key,
    required this.settingsStore,
    required this.initialSettings,
  });

  final SettingsStore settingsStore;
  final SettingsData initialSettings;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<PeopleApi>(create: (_) => PeopleApi()),
        RepositoryProvider<SettingsStore>.value(value: settingsStore),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<SettingsCubit>(
            create: (_) => SettingsCubit(settingsStore)..setInitial(initialSettings),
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