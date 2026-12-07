import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/favourites_store.dart';
import '../models/person.dart';

class FavouritesCubit extends Cubit<List<Person>> {
  FavouritesCubit(this._store) : super(const []);

  final FavouritesStore _store;

  void setInitial(List<Person> people) {
    if (!isClosed) emit(List.unmodifiable(people));
  }

  Future<void> load() async {
    final people = await _store.load();
    if (!isClosed) emit(List.unmodifiable(people));
  }

  bool isFavourite(String personId) {
    return state.any((p) => p.uuid == personId);
  }

  Future<void> toggle(Person person) async {
    final exists = state.any((p) => p.uuid == person.uuid);
    final updated = exists
        ? state.where((p) => p.uuid != person.uuid).toList()
        : [...state, person];

    await _store.save(updated);
    if (!isClosed) emit(List.unmodifiable(updated));
  }

  Future<void> remove(String personId) async {
    final updated = state.where((p) => p.uuid != personId).toList();
    await _store.save(updated);
    if (!isClosed) emit(List.unmodifiable(updated));
  }
}