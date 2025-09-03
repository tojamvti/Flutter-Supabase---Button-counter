// lib/services/supabase_service.dart
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  SupabaseService._();
  static SupabaseService? _instance;

  /// Lazy singleton – instancja powstaje dopiero przy pierwszym użyciu,
  /// czyli już po Supabase.initialize(...) z main.dart
  static SupabaseService get instance => _instance ??= SupabaseService._();

  // Zamiast trzymać klienta jako pole inicjalizowane zbyt wcześnie,
  // bierzemy go z getterem wtedy, gdy jest potrzebny:
  SupabaseClient get _sb => Supabase.instance.client;

  static Future<void> init() async {
    // Miejsce na ewentualne preloady w przyszłości.
    return;
  }

  /// Zwraca bieżącą wartość licznika. Tworzy wiersz = 0, jeśli nie istnieje.
  Future<int> getCounter({required String id}) async {
    final row = await _sb
        .from('counters')
        .select('value')
        .eq('id', id)
        .maybeSingle();

    if (row != null) {
      final v = row['value'];
      if (v is num) return v.toInt();
      throw StateError('Pole "value" ma nieoczekiwany typ: ${v.runtimeType}');
    }

    await _sb.from('counters').insert({'id': id, 'value': 0});
    return 0;
  }

  /// Inkrementuje licznik o 1 i zwraca nową wartość.
  /// 1) próbuje RPC increment_counter(counter_id text) returns int
  /// 2) fallback: upsert + update
  Future<int> incrementCounter({required String id}) async {
    try {
      final rpcRes = await _sb.rpc(
        'increment_counter',
        params: {'counter_id': id},
      );
      if (rpcRes is num) return rpcRes.toInt();
    } catch (_) {
      // fallback
    }

    await _sb.from('counters').upsert({'id': id, 'value': 0});

    final currentRow = await _sb
        .from('counters')
        .select('value')
        .eq('id', id)
        .single();

    final currentVal = (currentRow['value'] as num).toInt();
    final newVal = currentVal + 1;

    final updated = await _sb
        .from('counters')
        .update({'value': newVal})
        .eq('id', id)
        .select('value')
        .single();

    return (updated['value'] as num).toInt();
  }
}
