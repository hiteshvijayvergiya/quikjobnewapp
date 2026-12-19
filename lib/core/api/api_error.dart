/// Mirrors ErrorCode in shared/src/errors.ts. Screens decide what to do by the code, never by message text.
enum ApiErrorCode {
  validation,
  unauthenticated,
  forbidden,
  notFound('not_found'),
  conflict,
  badState('bad_state'),
  rateLimited('rate_limited'),
  limitReached('limit_reached'),
  internal;

  const ApiErrorCode([this._wire]);
  final String? _wire;

  /// The value the API sends.
  String get wire => _wire ?? name;

  /// Unknown codes (a newer API) count as internal, so old app builds still show a message.
  static ApiErrorCode fromWire(Object? value) => values.firstWhere((c) => c.wire == value, orElse: () => ApiErrorCode.internal);
}

/// Key in fieldErrors for problems that belong to the whole form (FORM_ERROR_KEY in shared).
const formErrorKey = '_form';

/// An error from the API or the network, in the one shape every screen understands.
class ApiException implements Exception {
  const ApiException(this.code, this.message, {this.status = 0, this.fieldErrors = const {}, this.requestId});

  /// No answer at all (offline, DNS, refused, timed out).
  const ApiException.network(this.message) : code = ApiErrorCode.internal, status = 0, fieldErrors = const {}, requestId = null;

  final ApiErrorCode code;
  final String message;

  /// HTTP status, 0 when the server never answered.
  final int status;

  /// { "field.path": ["message"] }, dotted for nested fields (answers.9).
  final Map<String, List<String>> fieldErrors;
  final String? requestId;

  bool get isNetwork => status == 0;

  /// The first message for one form field, or null.
  String? fieldError(String field) {
    final list = fieldErrors[field];
    return list == null || list.isEmpty ? null : list.first;
  }

  /// What to show at the top of a form: a whole-form error if there is one, else the message.
  String get formMessage => fieldError(formErrorKey) ?? message;

  @override
  String toString() => 'ApiException(${code.wire}, $status, $message${requestId == null ? '' : ', request $requestId'})';
}
