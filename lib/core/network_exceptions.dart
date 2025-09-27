class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  NetworkException(this.message, {this.statusCode});

  @override
  String toString() => 'NetworkException($statusCode): $message';
}

String mapGithubError(int statusCode, String body) {
  switch (statusCode) {
    case 401:
      return 'Unauthorized. Check your token.';
    case 403:
      if (body.contains('rate limit')) return 'Rate limit exceeded. Add a token.';
      return 'Forbidden.';
    case 404:
      return 'Not found.';
    case 422:
      return 'Validation failed.';
    case 500:
    case 502:
    case 503:
    case 504:
      return 'Server error. Please try again later.';
    default:
      return 'Request failed ($statusCode).';
  }
}


