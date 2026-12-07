# people_book

A Flutter application built with `flutter_bloc` (`Cubit`), `http`, and `shared_preferences` that browses random user profiles from `randomuser.me`, persists user settings (`seed`, `results`, `nats`), and stores favourite profiles for offline viewing.

## Features

- **People Directory (`PeopleListScreen`)**: Fetches people with pull-to-refresh (`refresh()`), pagination (`loadMore()`), loading/error states with retry, and navigation to profile details, Favourites, and Settings.
- **Profile Details (`PersonDetailsScreen`)**: Displays full profile information (avatar, name, contact details, address, birthday/age, coordinates) and lets users toggle favourite status.
- **Persisted Settings (`SettingsScreen`, `SettingsCubit`, `SettingsStore`)**: Configures and persists `seed`, page size (`results`), and nationality filters (`nats`) using `shared_preferences`, reloading the list on save.
- **Offline Favourites (`FavouritesScreen`, `FavouritesCubit`, `FavouritesStore`)**: Persists full serialized `Person` profiles locally so saved people remain accessible offline.

## Project Structure

- `lib/models/` — `Person` and `PeoplePage` models and serialization (`fromJson`, `toStoredJson`, `fromStoredJson`).
- `lib/data/` — `PeopleApi` client, `SettingsStore`, and `FavouritesStore`.
- `lib/cubit/` — `PeopleCubit`, `SettingsCubit`, and `FavouritesCubit`.
- `lib/screens/` — `PeopleListScreen`, `PersonDetailsScreen`, `SettingsScreen`, and `FavouritesScreen`.
- `lib/widgets/` — Reusable UI components such as `PersonTile`.
- `test/` — Unit and cubit tests using mock HTTP responses, JSON fixtures, and `SharedPreferences` mocks.

## Getting Started

```bash
flutter pub get
flutter run
