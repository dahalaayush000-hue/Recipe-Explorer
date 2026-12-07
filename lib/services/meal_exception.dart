class MealException implements Exception{
  const MealException(this.message);
  final String message;
  @override
  String toString() => 'MealException: $message';
}