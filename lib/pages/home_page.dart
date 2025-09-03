// lib/pages/home_page.dart
import 'package:flutter/material.dart';
import '../services/supabase_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int? _count;
  bool _loading = true;
  String? _error;

  final _svc = SupabaseService.instance;
  final String counterId = 'global'; // możesz zmienić na ID użytkownika itd.

  @override
  void initState() {
    super.initState();
    _loadCount();
  }

  Future<void> _loadCount() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final value = await _svc.getCounter(id: counterId);
      setState(() {
        _count = value;
      });
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _increment() async {
    setState(() => _error = null);
    try {
      final newVal = await _svc.incrementCounter(id: counterId);
      setState(() {
        _count = newVal;
      });
    } catch (e) {
      setState(() => _error = e.toString());
      // fallback: spróbuj odświeżyć
      await _loadCount();
    }
  }

  @override
  Widget build(BuildContext context) {
    final countText = _count?.toString() ?? '—';

    return Scaffold(
      appBar: AppBar(
        title: const Text('FibroTrack • Demo licznika'),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_error != null) ...[
                    Text(
                      'Błąd: $_error',
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (_loading)
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(),
                    )
                  else
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _increment,
                          icon: const Icon(Icons.add),
                          label: const Text('Kliknij'),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          countText,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 8),
                  Text(
                    'Liczba kliknięć dla ID="$counterId".',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
