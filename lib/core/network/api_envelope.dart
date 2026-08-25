import 'api_exception.dart';

/// For mutation endpoints (`create`/`update`/`delete`) whose `data` payload
/// carries no useful shape — checks `isSuccess` and throws an [ApiException]
/// (passed through as-is by [guardApiCall]) with the server message if not.
void checkEnvelopeSuccess(Map<String, dynamic> json) {
  final lower = <String, dynamic>{};
  json.forEach((key, value) => lower[key.toLowerCase()] = value);
  final isSuccess = lower['issuccess'] as bool? ?? false;
  if (isSuccess) return;
  final rawMessages = lower['messages'];
  final message = rawMessages is List && rawMessages.isNotEmpty
      ? rawMessages.map((e) => e.toString()).join('\n')
      : 'İşlem başarısız oldu.';
  throw ApiException(message);
}

/// Decodes the API's `{ data, messages, isSuccess }` response envelope.
///
/// Confirmed against the live API that most responses use camelCase keys,
/// but at least one error path returns PascalCase (`Data`/`Messages`/
/// `IsSuccess`) instead — so keys are looked up case-insensitively here.
class ApiEnvelope<T> {
  final T? data;
  final List<String> messages;
  final bool isSuccess;

  const ApiEnvelope({required this.data, required this.messages, required this.isSuccess});

  static Map<String, dynamic> _caseInsensitive(Map<String, dynamic> json) {
    final lower = <String, dynamic>{};
    json.forEach((key, value) => lower[key.toLowerCase()] = value);
    return lower;
  }

  factory ApiEnvelope.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json) fromData,
  ) {
    final map = _caseInsensitive(json);
    final rawMessages = map['messages'];
    return ApiEnvelope<T>(
      data: map['data'] == null ? null : fromData(map['data']),
      messages: rawMessages is List ? rawMessages.map((e) => e.toString()).toList() : const [],
      isSuccess: map['issuccess'] as bool? ?? false,
    );
  }

  String get errorMessage => messages.isNotEmpty ? messages.join('\n') : 'Bir hata oluştu';

  /// Returns [data], throwing [ApiException] if the call failed or the
  /// payload was unexpectedly empty.
  T requireData() {
    if (!isSuccess) throw ApiException(errorMessage);
    if (data == null) throw const ApiException('Sunucudan beklenmeyen bir yanıt alındı.');
    return data as T;
  }
}

/// Mirrors the API's `PaginatedModel<T>`.
class PaginatedResult<T> {
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final int totalRecords;
  final List<T> items;

  const PaginatedResult({
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.totalRecords,
    required this.items,
  });

  factory PaginatedResult.fromJson(Map<String, dynamic> json, T Function(Map<String, dynamic>) fromItem) {
    final lower = <String, dynamic>{};
    json.forEach((key, value) => lower[key.toLowerCase()] = value);
    final rawItems = lower['items'] as List? ?? const [];
    return PaginatedResult<T>(
      pageNumber: lower['pagenumber'] as int? ?? 1,
      pageSize: lower['pagesize'] as int? ?? rawItems.length,
      totalPages: lower['totalpages'] as int? ?? 1,
      totalRecords: lower['totalrecords'] as int? ?? rawItems.length,
      items: rawItems.map((e) => fromItem(e as Map<String, dynamic>)).toList(),
    );
  }
}
