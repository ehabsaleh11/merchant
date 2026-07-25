import 'package:merchant_app/core/SecureStorageService.dart';

import '../supabase_client.dart';
import '../models/offer_model.dart';

class OfferRepository {
  final client = SupabaseClientInstance.client;

  Future<List<OfferModel>> getOffers() async {
    final currentUser = await SecureStorageService.getUser();

    final response = await client
        .from('offers')
        .select()
        .eq('vendor_id', currentUser?.id ?? "");
    // if (response.error != null) return [];
    final data = response as List;
    return data.map((e) => OfferModel.fromMap(e)).toList();
  }

  Future<bool> addOffer(OfferModel offer) async {
    final response = await client.from('offers').insert([offer.toMap()]);
    return response == null;
  }

  Future<bool> deleteOffer(String id) async {
    final response = await client.from('offers').delete().eq('id', id);
    return response != null;
  }
}
