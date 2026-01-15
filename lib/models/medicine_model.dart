class Medicine {
  final String name;
  final bool morning;
  final bool afternoon;
  final bool night;
  bool takenMorning;
  bool takenAfternoon;
  bool takenNight;

  Medicine({
    required this.name,
    this.morning = false,
    this.afternoon = false,
    this.night = false,
    this.takenMorning = false,
    this.takenAfternoon = false,
    this.takenNight = false,
  });
}
