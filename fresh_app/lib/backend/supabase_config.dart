import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase connection settings are injected at build time.
/// Never place a service-role key in the mobile application.
class SupabaseConfig {
  SupabaseConfig._();

  static const projectUrl = String.fromEnvironment('SUPABASE_URL');
  static const publishableKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static bool get isConfigured =>
      projectUrl.startsWith('https://') && publishableKey.isNotEmpty;

  static Future<void> initialize() async {
    if (!isConfigured) return;
    await Supabase.initialize(
      url: projectUrl,
      anonKey: publishableKey,
    );
  }

  static SupabaseClient? get client =>
      isConfigured ? Supabase.instance.client : null;
}
