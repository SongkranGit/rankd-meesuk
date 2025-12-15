enum OccupationType {
  AGRICULTURE,
  WASTE_SORTING,
  TAILOR,
  TAXI,
  STONE_CARVING,
}

extension OccupationTypeExtension on OccupationType {
  String get id {
    switch (this) {
      case OccupationType.AGRICULTURE:
        return "1";
      case OccupationType.STONE_CARVING:
        return "2";
      case OccupationType.TAXI:
        return "3";
      case OccupationType.WASTE_SORTING:
        return "4";
      case OccupationType.TAILOR:
        return "5";
      default:
        return "0";
    }
  }
}
