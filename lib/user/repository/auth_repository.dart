import 'package:actual/common/model/login_response.dart';
import 'package:actual/common/model/token_response.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../common/const/data.dart';
import '../../common/dio/dio.dart';

part 'auth_repository.g.dart';


@riverpod
AuthRepository authRepository(Ref ref) {
  final dio = ref.watch(dioProvider);

  return AuthRepository(
    dio,
    baseUrl: 'http://$ip/auth',
  );
}

@RestApi()
abstract class AuthRepository {
  factory AuthRepository(Dio dio, {String baseUrl}) = _AuthRepository;

  @POST('/login')
  Future<LoginResponse> login(
      @Header('authorization') String authorization,
      );

  @POST('/token')
  @Headers({
    'refreshToken': 'true',
  })
  Future<TokenResponse> token();
}
