import 'package:material_ui/material_ui.dart';

import '../entry.dart';
import '../entry_queries.dart';
import '../sample_entries.dart';
import '../weather.dart';
import '../widgets/entry_card.dart';
import '../widgets/weather_line.dart';
import 'add_entry_screen.dart';
import 'entry_detail_screen.dart';

/// Step 4 of Roznamcha: the home screen, now with the weather.
///
/// It greets the user and shows the diary's entries in a list that the user
/// can search and sort, as in step 3. A tap on an entry opens its detail
/// screen, and the + button opens the add screen. New in step 4: a line
/// under the greeting shows the current temperature, loaded from the
/// internet.
///
/// It is a StatefulWidget, because it has things to remember: the entries,
/// the search text and the chosen order.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.name, required this.loadWeather});

  /// The name from the form, given to this screen by app_flow.dart.
  final String name;

  /// The function that loads the weather, for the weather line.
  final WeatherLoader loadWeather;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // The state. `[...sampleEntries]` copies the sample data into a new list
  // that this screen owns and may add to (`_openAddEntry` does).
  final List<Entry> _entries = [...sampleEntries];
  String _query = '';
  SortOrder _order = SortOrder.newestFirst;

  /// Opens the detail screen for [entry].
  void _openEntry(Entry entry) {
    // Data forward: the detail screen gets the entry through its
    // constructor, inside the route's `builder`.
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => EntryDetailScreen(entry: entry),
      ),
    );
  }

  /// Opens the add screen.
  void _openAddEntry() {
    // Data back: the add screen gets a callback, `onSave`, and calls it with
    // the new entry. `setState` makes the list build again with the entry
    // in it.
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

  /// Builds the part of the screen that shows the [visible] entries.
  Widget _buildList(List<Entry> visible) {
    // ListView.builder builds a row only when it is about to appear. Flutter
    // calls `itemBuilder` with the index of each row it needs. The padding
    // at the bottom leaves room for the + button.
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: visible.length,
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
    // The list on the screen is not stored: every build computes it from the
    // state. Search first, then sort what is left. `_entries` itself never
    // changes order.
    final visible = sortEntries(searchEntries(_entries, _query), _order);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Roznamcha'),
        // `actions` are the buttons at the end of the AppBar.
        actions: [
          // A button that opens a small menu. A tap on an item calls
          // `onSelected` with that item's `value`.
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
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              'Hi, ${widget.name}',
              style: text.headlineSmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // The weather line loads the weather by itself and shows one of
          // its three states. This screen only hands it the function.
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: WeatherLine(loadWeather: widget.loadWeather),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            // A plain TextField: nothing to validate, so no Form. `onChanged`
            // runs on every key press, so the list follows the typing.
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search your entries',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.search,
              // A tap anywhere else closes the keyboard.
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
          // Expanded gives the list all the height that is left. A list that
          // scrolls needs to know its height.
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
      // The round button that floats over the list, bottom right.
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddEntry,
        tooltip: 'Add an entry',
        child: const Icon(Icons.add),
      ),
    );
  }
}
