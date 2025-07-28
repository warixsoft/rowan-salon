import 'package:flutter/material.dart';
import 'package:rowan/config.dart';
import 'package:rowan/money.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> rows = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (!supabaseConfigured) { setState(() => loading = false); return; }
    final data = await Supabase.instance.client.from('services').select().order('minutes');
    setState(() { rows = List<Map<String, dynamic>>.from(data); loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(children: [
              for (final r in rows)
                ListTile(title: Text(r['name'] as String), trailing: Text('${r['minutes']}m · ${formatCents(r['price_cents'] as int)}')),
            ]),
    );
  }
}
