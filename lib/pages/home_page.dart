import 'package:flutter/material.dart';

import '../models/tech.dart';
import '../widgets/add_tech_dialog.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Tech> _techList = [];
  void _onFabPressed() {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: const Text('FAB Clicked'),
        action: SnackBarAction(label: 'Add', onPressed: _showAddDialog),
      ),
    );
  }

  Future<void> _showAddDialog() async {
    final newTech = await showDialog<Tech>(
      context: context,
      builder: (_) => const AddTechDialog(),
    );
    if (newTech != null) {
      setState(() => _techList.add(newTech));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text('Jurnal ListView + FAB'),
      ),
      body: ListView.builder(
        itemCount: _techList.length,
        itemBuilder: (context, index) {
          final tech = _techList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: tech.color),
              title: Text(tech.name),
              subtitle: Text(
                '${tech.platform} - ${tech.lang}\n'
                'Date: ${formatDate(tech.date)}',
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onFabPressed,
        tooltip: 'Add',
        child: const Icon(Icons.add),
      ),
    );
  }
}
