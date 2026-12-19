import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

const String studentName = 'Hilal Adam';
const String flutterUrl = 'https://flutter.dev';

/// A URL no app can open, used by the "Simulate failure" switch (Challenge 2).
const String brokenUrl = 'no-such-scheme://flutter.dev';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explore Plugins in Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Explore Plugins in Flutter'),
              Text(studentName, style: TextStyle(fontSize: 14)),
            ],
          ),
        ),
        // The body is its own widget, so its BuildContext is below the
        // Scaffold and ScaffoldMessenger.of(context) can show a SnackBar.
        body: const PluginsBody(),
      ),
    );
  }
}

class PluginsBody extends StatelessWidget {
  const PluginsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '1. url_launcher',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          OpenWebsiteSection(),
          Divider(height: 48),
          Text(
            '2. shared_preferences',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          StorageSection(),
        ],
      ),
    );
  }
}

/// Step 1 + Challenge 2: open flutter.dev, show a SnackBar if it fails.
class OpenWebsiteSection extends StatefulWidget {
  const OpenWebsiteSection({super.key});

  @override
  State<OpenWebsiteSection> createState() => _OpenWebsiteSectionState();
}

class _OpenWebsiteSectionState extends State<OpenWebsiteSection> {
  bool _simulateFailure = false;

  Future<void> _openWebsite() async {
    final url = Uri.parse(_simulateFailure ? brokenUrl : flutterUrl);
    bool opened;
    try {
      opened = await launchUrl(url);
    } catch (_) {
      opened = false;
    }
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the website')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: ElevatedButton(
            onPressed: _openWebsite,
            child: const Text('Open Flutter Website'),
          ),
        ),
        SwitchListTile(
          title: const Text('Simulate failure'),
          value: _simulateFailure,
          onChanged: (value) => setState(() => _simulateFailure = value),
        ),
      ],
    );
  }
}

/// Step 3: save and load a string with shared_preferences.
class StorageSection extends StatefulWidget {
  const StorageSection({super.key});

  @override
  State<StorageSection> createState() => _StorageSectionState();
}

class _StorageSectionState extends State<StorageSection> {
  final TextEditingController _controller = TextEditingController();
  String _storedValue = '';

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('myKey', _controller.text);
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _storedValue = prefs.getString('myKey') ?? 'No Data';
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: 'Enter some text',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _saveData,
              child: const Text('Save Data'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: _loadData,
              child: const Text('Load Data'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Stored Value: $_storedValue',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
      ],
    );
  }
}
