import 'dart:io';

import 'package:cameragps2/presentation/infrastructure/services/camera/camera_gallery_services_impl.dart';
import 'package:cameragps2/presentation/infrastructure/services/gps/location_services.dart';
import 'package:cameragps2/presentation/infrastructure/services/gps/location_services_impl.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Prueba Gps y Camera')),
      body: BodyWidget(),
    );
  }
}

class BodyWidget extends StatefulWidget {
  const BodyWidget({super.key});

  @override
  State<BodyWidget> createState() => _BodyWidgetState();
}

class _BodyWidgetState extends State<BodyWidget> {
  File? imagen;
  bool cambio = false, mostrarCordenadas = false;
  double? latitud, longitud;
  final LocationServices ubicacion = LocationServicesImpl();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10),
        CameraCustom(cambio: cambio, imagen: imagen),
        CustomBotton(
          tituloBoton: 'Tomar Foto',
          onPressed: () async {
            final imagenTomada = await CameraGalleryServicesImpl().takePhoto();
            if (imagenTomada == null) return;
            imagen = File(imagenTomada);
            setState(() {
              cambio = true;
            });
          },
        ),
        SizedBox(height: 200),
        Text('Coodernadas'),
        if (mostrarCordenadas) Text('Latitud: $latitud - Longitud: $longitud'),
        CustomBotton(
          tituloBoton: 'Obtener Coordenadas GPS',
          onPressed: () async {
            final coordenadas = await ubicacion.getCurrentLocation();
            if (coordenadas != null) {
              latitud = coordenadas.latitud;
              longitud = coordenadas.longitud;
              setState(() {
                mostrarCordenadas = true;
              });
            }
          },
        ),
      ],
    );
  }
}

class CustomBotton extends StatelessWidget {
  final void Function()? onPressed;
  final String tituloBoton;
  const CustomBotton({super.key, this.onPressed, required this.tituloBoton});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
      onPressed: onPressed,
      child: Text(tituloBoton, style: TextStyle(color: Colors.white)),
    );
  }
}

class CameraCustom extends StatelessWidget {
  const CameraCustom({super.key, required this.cambio, this.imagen});

  final bool cambio;
  final File? imagen;

  @override
  Widget build(BuildContext context) {
    return Align(
      child: SizedBox(
        height: 200,
        width: 200,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: cambio
              ? Image.file(imagen!, fit: BoxFit.cover, height: 200, width: 200)
              : Image.asset(
                  'assets/images/no-image.jpg',
                  fit: BoxFit.cover,
                  height: 200,
                  width: 200,
                ),
        ),
      ),
    );
  }
}
