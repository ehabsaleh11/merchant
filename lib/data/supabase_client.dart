import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/constants.dart';

class SupabaseClientInstance {
  static final SupabaseClient client = SupabaseClient(
    AppConstants.supabaseUrl,
    AppConstants.supabaseAnonKey,
  );
}
