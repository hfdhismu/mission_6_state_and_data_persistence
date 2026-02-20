import 'package:hive_flutter/hive_flutter.dart';
import '../models/trip.dart';

class HiveService {
  static const String tripBoxName = 'tripsBox';

  static Future<void> init() async {
    // Init Hive
    await Hive.initFlutter();

    // Register Adapter
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TripAdapter());
    }

    // Open Box
    await Hive.openBox<Trip>(tripBoxName);
  }

  // Get Box
  static Box<Trip> getTripBox() {
    return Hive.box<Trip>(tripBoxName);
  }
}
