# Lab Notes — People Book

## Demo
- [Screen Recording Demo](https://drive.google.com/file/d/1vA2w9dsUPPqNz76got9r9PgYtHiwgEs7/view?usp=sharing)

## Architecture & State Management
- **Cubit over raw `setState`**: `PeopleCubit`, `SettingsCubit`, and `FavouritesCubit` isolate API calls, pagination, preferences, and saved favourites from widgets, keeping UI rebuilds targeted and state transitions testable.
- **Root Injection**: `MultiRepositoryProvider` provides `PeopleApi`, `SettingsStore`, and `FavouritesStore`, while `MultiBlocProvider` exposes `SettingsCubit`, `FavouritesCubit`, and `PeopleCubit` above `MaterialApp`.

## API & Pagination (`randomuser.me`)
- **Deterministic Pagination**: Passing the same `seed` with incrementing `page` values keeps `load()` and `loadMore()` consistent without duplicate users.
- **Pull-to-Refresh**: `refresh()` generates a new timestamp seed (`DateTime.now().millisecondsSinceEpoch.toString()`) while preserving the active `results` count and `nats` filter.

## Persistence & Offline Favourites
- **Settings Persistence**: `SettingsStore` saves `seed`, `results`, and `nats` in `SharedPreferences` and loads them in `main()` before `runApp` so the initial request uses saved preferences.
- **Offline Favourites**: `FavouritesStore` serializes full `Person` objects (`toStoredJson()` / `fromStoredJson()`) in `SharedPreferences` rather than storing UUIDs alone, so `FavouritesScreen` works offline without needing a single-user lookup endpoint.

## Milestones
- Tagged incrementally along `main`: `P2-API`, `P3-CUBIT`, `P4-PREFS`, and `P5-FAVS`.
