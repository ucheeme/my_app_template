class LocationDeniedException implements Exception {
  const LocationDeniedException({required this.message});

  final String message;
}
