import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StringListProvider extends ChangeNotifier {
  final List<String> _items = [];

  List<String> get items => List.unmodifiable(_items);

  void addItem(String value) {
    if (value.trim().isEmpty) return;
    _items.add(value.trim());
    notifyListeners();
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => StringListProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab - Question 9',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ListProviderHome(),
    );
  }
}

class ListProviderHome extends StatefulWidget {
  const ListProviderHome({super.key});

  @override
  State<ListProviderHome> createState() => _ListProviderHomeState();
}

class _ListProviderHomeState extends State<ListProviderHome> {
  final TextEditingController _controller = TextEditingController();

  void _add() {
    final val = _controller.text;
    if (val.trim().isEmpty) return;
    Provider.of<StringListProvider>(context, listen: false).addItem(val);
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StringListProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Provider: List of Strings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Enter a string',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _add(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _add, child: const Text('Add'))
              ],
            ),
            const SizedBox(height: 16),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Items:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: provider.items.isEmpty
                  ? const Center(child: Text('No items yet. Add some above.'))
                  : ListView.separated(
                      itemCount: provider.items.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final item = provider.items[index];
                        return ListTile(
                          leading: CircleAvatar(child: Text('${index+1}')),
                          title: Text(item),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
