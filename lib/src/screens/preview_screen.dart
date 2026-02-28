import 'package:flutter/material.dart';

class PreviewScreen extends StatefulWidget {
  const PreviewScreen({super.key});

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 3, vsync: this);
  bool _switchValue = true;
  bool _checkboxValue = true;
  int _radioValue = 0;
  double _sliderValue = 0.4;

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              AppBar(
                title: const Text('App bar preview'),
                automaticallyImplyLeading: false,
                actions: const [
                  Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Icon(Icons.star_border),
                  ),
                ],
              ),
              TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Overview'),
                  Tab(text: 'Styles'),
                  Tab(text: 'Controls'),
                ],
              ),
              SizedBox(
                height: 160,
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    Center(child: Text('Tabs and app bar')), 
                    Center(child: Text('Preview layout')),
                    Center(child: Text('All controls')),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Text styles', style: textTheme.titleLarge),
                const SizedBox(height: 8),
                _styleRow('Display large', textTheme.displayLarge),
                _styleRow('Display medium', textTheme.displayMedium),
                _styleRow('Display small', textTheme.displaySmall),
                _styleRow('Headline large', textTheme.headlineLarge),
                _styleRow('Headline medium', textTheme.headlineMedium),
                _styleRow('Headline small', textTheme.headlineSmall),
                _styleRow('Title large', textTheme.titleLarge),
                _styleRow('Title medium', textTheme.titleMedium),
                _styleRow('Title small', textTheme.titleSmall),
                _styleRow('Body large', textTheme.bodyLarge),
                _styleRow('Body medium', textTheme.bodyMedium),
                _styleRow('Body small', textTheme.bodySmall),
                _styleRow('Label large', textTheme.labelLarge),
                _styleRow('Label medium', textTheme.labelMedium),
                _styleRow('Label small', textTheme.labelSmall),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              runSpacing: 12,
              spacing: 12,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Elevated'),
                ),
                FilledButton(
                  onPressed: () {},
                  child: const Text('Filled'),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Outlined'),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('Text'),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border),
                  tooltip: 'Tooltip preview',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Text field', hintText: 'Type here'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: 'Option A',
                  decoration: const InputDecoration(labelText: 'Dropdown'),
                  items: const [
                    DropdownMenuItem(value: 'Option A', child: Text('Option A')),
                    DropdownMenuItem(value: 'Option B', child: Text('Option B')),
                  ],
                  onChanged: (_) {},
                ),
                const SizedBox(height: 12),
                SwitchListTile.adaptive(
                  title: const Text('Switch'),
                  value: _switchValue,
                  onChanged: (value) => setState(() => _switchValue = value),
                ),
                CheckboxListTile(
                  title: const Text('Checkbox'),
                  value: _checkboxValue,
                  onChanged: (value) => setState(() => _checkboxValue = value ?? false),
                ),
                RadioListTile<int>(
                  title: const Text('Radio option'),
                  value: 0,
                  groupValue: _radioValue,
                  onChanged: (value) => setState(() => _radioValue = value ?? 0),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Slider(
                  value: _sliderValue,
                  onChanged: (value) => setState(() => _sliderValue = value),
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(value: _sliderValue),
                const SizedBox(height: 12),
                const LinearProgressIndicator(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 8,
              children: [
                const Chip(label: Text('Chip one')),
                const Chip(label: Text('Chip two')),
                InputChip(label: const Text('Input chip'), onPressed: () {}),
                FilterChip(label: const Text('Filter chip'), selected: true, onSelected: (_) {}),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.palette_outlined),
                title: Text('List tile'),
                subtitle: Text('Subtitle and icon theme'),
                trailing: Icon(Icons.chevron_right),
              ),
              const Divider(height: 1),
              ListTile(
                leading: Icon(Icons.settings_outlined),
                title: Text('Another tile'),
                subtitle: Text('Divider theme preview'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 12,
              children: [
                FilledButton.icon(
                  onPressed: () => _showPreviewDialog(context),
                  icon: const Icon(Icons.chat_bubble_outline),
                  label: const Text('Dialog'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _showPreviewSnack(context),
                  icon: const Icon(Icons.notifications_none),
                  label: const Text('Snack bar'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _styleRow(String label, TextStyle? style) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label, style: Theme.of(context).textTheme.labelMedium)),
          Expanded(child: Text('Sample text', style: style)),
        ],
      ),
    );
  }

  void _showPreviewDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Dialog title'),
          content: const Text('This dialog uses the current theme settings.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Confirm')),
          ],
        );
      },
    );
  }

  void _showPreviewSnack(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('SnackBar preview')), 
    );
  }
}
