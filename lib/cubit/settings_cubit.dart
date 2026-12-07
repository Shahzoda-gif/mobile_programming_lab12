import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/settings_store.dart';

class SettingsCubit extends Cubit<SettingsData> {
  SettingsCubit(this._store) : super(const SettingsData());

  final SettingsStore _store;

  void setInitial(SettingsData data) {
  if (!isClosed) emit(data);
}

  Future<void> load() async {
    final data = await _store.load();
    if (!isClosed) emit(data);
  }

  Future<void> saveSettings({
    required String seed,
    required int results,
    required List<String> nats,
  }) async {
    final updated = SettingsData(
      seed: seed.trim().isEmpty ? 'lab12' : seed.trim(),
      results: results,
      nats: nats,
    );
    await _store.save(updated);
    if (!isClosed) emit(updated);
  }
}