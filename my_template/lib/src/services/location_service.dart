import 'package:geolocator/geolocator.dart';
import 'package:my_template/src/shared/models/exceptions.dart';

abstract class LocationService {
  Future<Position?> getLocation();
}

class LocationServiceImpl implements LocationService {
  @override
  Future<Position?> getLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return null;
    }

    var permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.deniedForever) {
      throw const LocationDeniedException(
        message: 'Access to location has been denied forever',
      );
    }

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        throw const LocationDeniedException(
          message: 'Access to location has been denied',
        );
      }
    }

    return Geolocator.getCurrentPosition();
  }
}
