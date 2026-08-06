// custom_code/tracking_service.dart

import 'dart:async';

import 'package:location/location.dart' as loc;

class TrackingService {
  // Única instancia de Location

  static final loc.Location locationService = loc.Location();

  // Suscripción y última posición

  static StreamSubscription<loc.LocationData>? subscription;

  static loc.LocationData? previousLocation;
}
