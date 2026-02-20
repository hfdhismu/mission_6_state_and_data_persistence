import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/trip.dart';
import '../services/hive_service.dart';

final tripProvider =
    StateNotifierProvider<TripNotifier, AsyncValue<List<Trip>>>(
  (ref) => TripNotifier(),
);

class TripNotifier extends StateNotifier<AsyncValue<List<Trip>>> {
  TripNotifier() : super(const AsyncValue.loading()) {
    loadTrips();
  }

  final box = HiveService.getTripBox();

  // 🔥 Load data pertama kali
  Future<void> loadTrips() async {
    try {
      final trips = box.values.toList();
      state = AsyncValue.data(trips);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  // 🔥 Tambah Trip
  Future<void> addTrip(Trip trip) async {
    await box.put(trip.id, trip);
    _refresh();
  }

  // 🔥 Edit Trip
  Future<void> editTrip(Trip trip) async {
    await box.put(trip.id, trip);
    _refresh();
  }

  // 🔥 Hapus Trip
  Future<void> deleteTrip(String id) async {
    await box.delete(id);
    _refresh();
  }

  // 🔄 Refresh state dari Hive
  void _refresh() {
    final trips = box.values.toList();
    state = AsyncValue.data(trips);
  }
}
