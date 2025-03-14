import 'dart:developer';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/packages/contacts/contacts_fetch.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/routes/route_generator.dart';

class LocationService {
  Future<Either<Failure, String>> getLoation() async {
    try {
      bool servicePermission = false;
      servicePermission == await Geolocator.isLocationServiceEnabled();
      LocationPermission locationPermission;
      if (!servicePermission) {
        print('no location permision');
      }
      locationPermission = await Geolocator.checkPermission();
      if (locationPermission == LocationPermission.denied) {
        locationPermission = await Geolocator.requestPermission();
      }
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      double latitude = position.latitude;
      double longitude = position.longitude;
      String? address = await getAddressFromLatLng(latitude, longitude);
      //log('Latitude: $latitude, Longitude: $longitude');
      return Right(address ?? '');
    } on DioException catch (e) {
      return Left(Failure(message: e.toString()));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  // Future<List<double>?> getLatLong() async {
  //   try {
  //     bool servicePermission = false;
  //     servicePermission == await Geolocator.isLocationServiceEnabled();
  //     LocationPermission locationPermission;
  //     if (!servicePermission) {
  //       print('no location permision');
  //     }
  //     print('location => 1');
  //     locationPermission = await Geolocator.checkPermission();
  //     print('location => 2');
  //     if (locationPermission == LocationPermission.denied) {
  //       locationPermission = await Geolocator.requestPermission();
  //       print('location => 3');
  //     }
  //     Position position = await Geolocator.getCurrentPosition(
  //       desiredAccuracy: LocationAccuracy.high,
  //     );
  //     print('location => 4');
  //     double latitude = position.latitude;
  //     double longitude = position.longitude;
  //     return [latitude, longitude];
  //   } catch (e) {
  //     print('error location =>$e');
  //     return null;
  //   }
  // }

  Future<Position?> _requestLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      log('Location services are disabled.');
      return null;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        log('Location permission denied.');
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      log('Location permission permanently denied.');
      bool userOpenedSettings = await showPermissionDialog("Location");
      if (userOpenedSettings) {
        permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.deniedForever) {
          return null;
        }
      }
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  /// Show permission dialog when access is permanently denied
  Future<bool> showPermissionDialog(String permission) async {
    return await showDialog<bool>(
          context: navigatorKey.currentContext!,
          builder: (context) => PermissionRequiredDialog(
            permission: permission,
          ),
        ) ??
        false;
  }

  /// Get latitude and longitude
  Future<List<double>?> getLatLong() async {
    Position? position = await _requestLocationPermission();
    if (position == null) return null;
    return [position.latitude, position.longitude];
  }

  Future<String?> getAddressFromLatLng(
      double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      Placemark place = placemarks[0];
      String address =
          "${place.street}, ${place.locality}, ${place.country} ${place.subAdministrativeArea} ${place.subLocality}";
      log('Address $address');
      return address;
    } catch (e) {
      return null;
    }
  }

  Future<String?> getCityFromLatLng(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      Placemark place = placemarks[0];
      String? address = place.street ?? place.locality;
      log('Address $address');

      return address;
    } catch (e) {
      return null;
    }
  }
}

// import 'dart:developer';
// import 'package:bizkit/core/model/failure/failure.dart';
// import 'package:bizkit/core/routes/route_generator.dart';
// import 'package:bizkit/packages/contacts/contacts_fetch.dart';
// import 'package:dartz/dartz.dart';
// import 'package:dio/dio.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:flutter/material.dart';

// class LocationService {
//   LocationService();

//   /// Get location with proper permission handling
//   Future<Either<Failure, String>> getLocation() async {
//     try {
//       Position? position = await _requestLocationPermission();
//       if (position == null)
//         return Left(Failure(message: "Location permission denied"));

//       double latitude = position.latitude;
//       double longitude = position.longitude;
//       String? address = await getAddressFromLatLng(latitude, longitude);
//       return Right(address ?? '');
//     } on DioException catch (e) {
//       return Left(Failure(message: e.toString()));
//     } catch (e) {
//       return Left(Failure(message: e.toString()));
//     }
//   }

//   /// Request Location Permission with Dialog Handling
//   Future<Position?> _requestLocationPermission() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       log('Location services are disabled.');
//       return null;
//     }

//     LocationPermission permission = await Geolocator.checkPermission();

//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         log('Location permission denied.');
//         return null;
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       log('Location permission permanently denied.');
//       bool userOpenedSettings = await showPermissionDialog("Location");
//       if (userOpenedSettings) {
//         permission = await Geolocator.checkPermission();
//         if (permission == LocationPermission.deniedForever) return null;
//       } else {
//         return null;
//       }
//     }

//     return await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high);
//   }

//   /// Show permission dialog when access is permanently denied
//   Future<bool> showPermissionDialog(String permission) async {
//     return await showDialog<bool>(
//           context: navigatorKey.currentContext!,
//           builder: (context) => PermissionRequiredDialog(
//             permission: permission,
//           ),
//         ) ??
//         false;
//   }

//   /// Get latitude and longitude
//   Future<List<double>?> getLatLong() async {
//     Position? position = await _requestLocationPermission();
//     if (position == null) return null;
//     return [position.latitude, position.longitude];
//   }

//   /// Convert coordinates to address
//   Future<String?> getAddressFromLatLng(
//       double latitude, double longitude) async {
//     try {
//       List<Placemark> placemarks =
//           await placemarkFromCoordinates(latitude, longitude);
//       if (placemarks.isEmpty) return null;

//       Placemark place = placemarks[0];
//       return "${place.street}, ${place.locality}, ${place.country}";
//     } catch (e) {
//       log('Error getting address: $e');
//       return null;
//     }
//   }

//   Future<String?> getCityFromLatLng(double latitude, double longitude) async {
//     try {
//       List<Placemark> placemarks =
//           await placemarkFromCoordinates(latitude, longitude);
//       Placemark place = placemarks[0];
//       String? address = place.street ?? place.locality;
//       log('Address $address');

//       return address;
//     } catch (e) {
//       return null;
//     }
//   }
// }
