import 'package:cameragps2/presentation/infrastructure/services/gps/location_services.dart';
import 'package:cameragps2/presentation/infrastructure/services/gps/mis_cordenadas_entity.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';

class LocationServicesImpl extends LocationServices {
  @override
  Future<MisCordenadas?> getCurrentLocation() async {
    // 1. Verificar si los servicios de ubicación están habilitados
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      debugPrint('Los servicios de ubicación están deshabilitados.');
      // Opcional: podrías intentar abrir la configuración de ubicación
      // await Geolocator.openLocationSettings();
      return null;
    }

    // 2. Verificar permisos
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        debugPrint('Los permisos de ubicación fueron denegados');
        return null;
      }
    }

    // 3. Manejar permisos denegados permanentemente
    if (permission == LocationPermission.deniedForever) {
      debugPrint('Los permisos de ubicación están denegados permanentemente.');
      // Opcional: podrías abrir la configuración de la app
      // await Geolocator.openAppSettings();
      return null;
    }

    // 4. Si todo está bien, obtener la ubicación
    try {
      // --- INICIO DEL CAMBIO ---

      // Define la configuración de ubicación
      final LocationSettings locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high, // La precisión que querías
        // Añadí un límite de tiempo (opcional pero recomendado)
        // Si no obtiene la ubicación en 10 segundos, lanza una excepción
        timeLimit: Duration(seconds: 10),
      );

      // Pasa el objeto 'settings' en lugar de 'desiredAccuracy'
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: locationSettings,
      );

      // --- FIN DEL CAMBIO ---

      // Devuelve tu clase personalizada
      return MisCordenadas(
        latitud: position.latitude,
        longitud: position.longitude,
      );
    } catch (e) {
      // Manejar cualquier error (incluyendo TimeoutException si se supera timeLimit)
      debugPrint('Error al obtener la ubicación: $e');
      return null;
    }
  }
}
