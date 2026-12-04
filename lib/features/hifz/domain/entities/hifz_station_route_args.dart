import 'package:hojaty/features/hifz/domain/entities/station_road.dart';

class HifzStationRouteArgs {
  final int surahId;
  final StationRoad station;
  final int? initialDayNumber;

  const HifzStationRouteArgs({
    required this.surahId,
    required this.station,
    this.initialDayNumber,
  });
}

