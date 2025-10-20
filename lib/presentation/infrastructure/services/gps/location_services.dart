

import 'package:cameragps2/presentation/infrastructure/services/gps/mis_cordenadas_entity.dart';

abstract class LocationServices {
  Future<MisCordenadas?> getCurrentLocation();
}