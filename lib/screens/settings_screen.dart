import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/people_cubit.dart';
import '../cubit/settings_cubit.dart';
import '../data/settings_store.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const _pageSizes = [10, 20, 50];
  static const _availableNats = [
    'US',
    'GB',
    'FR',
    'DE',
    'BR',
    'IR',
    'AU',
    'CA',
  ];

  late final TextEditingController _seedController;
  late int _results;
  late Set<String> _selectedNats;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final current = context.read<SettingsCubit>().state;
    _seedController = TextEditingController(text: current.seed);
    _results = _pageSizes.contains(current.results) ? current.results : 20;
    _selectedNats = current.nats.toSet();
  }

  @override
  void dispose() {
    _seedController.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    if (_saving) return;
    setState(() => _saving = true);

    final normalizedSeed = _seedController.text.trim().isEmpty
        ? 'lab12'
        : _seedController.text.trim();
    final natsList = _availableNats.where(_selectedNats.contains).toList();

    await context.read<SettingsCubit>().saveSettings(
          seed: normalizedSeed,
          results: _results,
          nats: natsList,
        );

    if (!mounted) return;
    await context.read<PeopleCubit>().load(
          seed: normalizedSeed,
          results: _results,
          nats: natsList,
        );

    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingsCubit, SettingsData>(
      listener: (context, data) {
        if (!_saving) {
          _seedController.text = data.seed;
          setState(() {
            _results = _pageSizes.contains(data.results) ? data.results : 20;
            _selectedNats = data.nats.toSet();
          });
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Settings'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              controller: _seedController,
              decoration: const InputDecoration(
                labelText: 'Seed',
                hintText: 'e.g. lab12',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Results per page',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              segments: _pageSizes
                  .map(
                    (size) => ButtonSegment<int>(
                      value: size,
                      label: Text('$size'),
                    ),
                  )
                  .toList(),
              selected: {_results},
              onSelectionChanged: (selection) {
                setState(() => _results = selection.first);
              },
            ),
            const SizedBox(height: 24),
            Text(
              'Nationalities',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _availableNats.map((nat) {
                final isSelected = _selectedNats.contains(nat);
                return FilterChip(
                  label: Text(nat),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedNats.add(nat);
                      } else {
                        _selectedNats.remove(nat);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _saving ? null : _onSave,
              child: _saving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}