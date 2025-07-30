import 'package:flutter/material.dart';
import 'package:rowan/config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ChairScreen extends StatefulWidget {
  const ChairScreen({super.key});
  @override
  State<ChairScreen> createState() => _ChairScreenState();
}

class _ChairScreenState extends State<ChairScreen> {
  List<Map<String, dynamic>> stylists = [];
  List<Map<String, dynamic>> services = [];
  String? stylist;
  String? service;
  String? message;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (!supabaseConfigured) return;
    final s = await Supabase.instance.client.from('stylists').select();
    final v = await Supabase.instance.client.from('services').select();
    setState(() {
      stylists = List<Map<String, dynamic>>.from(s);
      services = List<Map<String, dynamic>>.from(v);
      stylist = stylists.isNotEmpty ? stylists.first['id'] as String : null;
      service = services.isNotEmpty ? services.first['id'] as String : null;
    });
  }

  Future<void> submit() async {
    if (stylist == null || service == null) return;
    final starts = DateTime.now().add(const Duration(days: 2)).copyWith(hour: 11, minute: 0);
    try {
      await Supabase.instance.client.rpc('book_chair', params: {
        'stylist': stylist,
        'service': service,
        'starts': starts.toUtc().toIso8601String(),
      });
      setState(() => message = 'Chair held');
    } catch (e) {
      setState(() => message = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chair')),
      body: ListView(padding: const EdgeInsets.all(24), children: [
        DropdownButtonFormField<String>(
          value: stylist,
          items: stylists.map((d) => DropdownMenuItem(value: d['id'] as String, child: Text(d['full_name'] as String))).toList(),
          onChanged: (v) => setState(() => stylist = v),
          decoration: const InputDecoration(labelText: 'Who'),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: service,
          items: services.map((d) => DropdownMenuItem(value: d['id'] as String, child: Text(d['name'] as String))).toList(),
          onChanged: (v) => setState(() => service = v),
          decoration: const InputDecoration(labelText: 'What'),
        ),
        const SizedBox(height: 16),
        FilledButton(onPressed: submit, child: const Text('Hold the chair')),
        if (message != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(message!)),
      ]),
    );
  }
}
