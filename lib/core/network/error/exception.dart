class ServerException implements Exception {
  final String? errorMessage;
  final int? statusCode;
  final Map<String, dynamic>? extra;

  const ServerException({this.errorMessage, this.statusCode, this.extra});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServerException) return false;
    return other.errorMessage == errorMessage &&
        other.statusCode == statusCode &&
        other.extra == extra;
  }

  @override
  int get hashCode => Object.hash(errorMessage, statusCode, extra);
}
