// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restaurant_rating_repository.dart';

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _RestaurantRatingRepository implements RestaurantRatingRepository {
  _RestaurantRatingRepository(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<CursorPagination<RatingModel>> paginate({
    PaginationParams? paginationParams = const PaginationParams(),
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.addAll(paginationParams?.toJson() ?? <String, dynamic>{});
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{r'accessToken': 'true'};
    _headers.removeWhere((k, v) => v == null);
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<CursorPagination<RatingModel>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late CursorPagination<RatingModel> _value;
    try {
      _value = CursorPagination<RatingModel>.fromJson(
        _result.data!,
        (json) => RatingModel.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}

// dart format on

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(restaurantRatingRepository)
final restaurantRatingRepositoryProvider = RestaurantRatingRepositoryFamily._();

final class RestaurantRatingRepositoryProvider
    extends
        $FunctionalProvider<
          RestaurantRatingRepository,
          RestaurantRatingRepository,
          RestaurantRatingRepository
        >
    with $Provider<RestaurantRatingRepository> {
  RestaurantRatingRepositoryProvider._({
    required RestaurantRatingRepositoryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'restaurantRatingRepositoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$restaurantRatingRepositoryHash();

  @override
  String toString() {
    return r'restaurantRatingRepositoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<RestaurantRatingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RestaurantRatingRepository create(Ref ref) {
    final argument = this.argument as String;
    return restaurantRatingRepository(ref, id: argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RestaurantRatingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RestaurantRatingRepository>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RestaurantRatingRepositoryProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$restaurantRatingRepositoryHash() =>
    r'30786972ac5ff290ab7346b0a07785e3efb46c2c';

final class RestaurantRatingRepositoryFamily extends $Family
    with $FunctionalFamilyOverride<RestaurantRatingRepository, String> {
  RestaurantRatingRepositoryFamily._()
    : super(
        retry: null,
        name: r'restaurantRatingRepositoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RestaurantRatingRepositoryProvider call({required String id}) =>
      RestaurantRatingRepositoryProvider._(argument: id, from: this);

  @override
  String toString() => r'restaurantRatingRepositoryProvider';
}
