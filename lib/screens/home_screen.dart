import 'package:material_ui/material_ui.dart';

import '../entry.dart';
import '../entry_queries.dart';
import '../sample_entries.dart';
import '../widgets/entry_card.dart';
import 'entry_detail_screen.dart';
import 'add_entry_screen.dart';

/// Step 3 of Roznamcha: the home screen, now with the diary's entries.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.name});

  final String name;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Entry> _entries = [...sampleEntries];
  String _query = '';
  SortOrder _order = SortOrder.newestFirst;

  /// Opens the detail screen for an entry.
  void _openEntry(Entry entry) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => EntryDetailScreen(entry: entry),
      ),
    );
  }

  /// Opens the add screen.
  void _openAddEntry() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => AddEntryScreen(
          onSave: (entry) {
            setState(() {
              _entries.add(entry);
            });
          },
        ),
      ),
    );
  }

  /// Builds the list of visible entries.
  Widget _buildList(List<Entry> visible) {
    return ListView.builder(
      itemCount: visible.length,
      padding: const EdgeInsets.only(bottom: 88),
      itemBuilder: (context, index) {
        final entry = visible[index];
        return EntryCard(entry: entry, onTap: () => _openEntry(entry));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final visible = sortEntries(searchEntries(_entries, _query), _order);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Roznamcha'),
        actions: [
          PopupMenuButton<SortOrder>(
            icon: const Icon(Icons.sort),
            tooltip: 'Sort',
            initialValue: _order,
            onSelected: (order) {
              setState(() {
                _order = order;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: SortOrder.newestFirst,
                child: Text('Newest first'),
              ),
              PopupMenuItem(
                value: SortOrder.oldestFirst,
                child: Text('Oldest first'),
              ),
              PopupMenuItem(
                value: SortOrder.titleAToZ,
                child: Text('Title A to Z'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Text(
              'Hi, ${widget.name}',
              style: text.headlineSmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search your entries',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.search,
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: visible.isEmpty
                ? Center(
                    child: Text(
                      'No entries match your search.',
                      style: text.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  )
                : _buildList(visible),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddEntry,
        tooltip: 'Add an entry',
        child: const Icon(Icons.add),
      ),
    );
  }
}
