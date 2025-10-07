class AppExceptions implements Exception {
  final _message;
  final prefix;

  AppExceptions([this._message, this.prefix]);

  @override
  String toString() {
    return '$_message$prefix';
  }
}

class NoInternetException extends AppExceptions {
  NoInternetException([String? message])
    : super(message, 'No Internet Connectivity');
}

class UnauthorisedException extends AppExceptions {
  UnauthorisedException([String? message])
    : super(message, 'You dont have an access to this');
}

class RequestTimeOutException extends AppExceptions {
  RequestTimeOutException([String? message])
    : super(message, 'Request Time out');
}

class FetchDataException extends AppExceptions {
  FetchDataException([String? message])
    : super(message, 'Failed to fetch data');
}
