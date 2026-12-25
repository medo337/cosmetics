import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/network/api_constants.dart';
import 'package:cosmetics_1/core/network/api_exception.dart';
import 'package:cosmetics_1/core/network/token_storage.dart';
import 'package:cosmetics_1/features/auth/view/login_view.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiClient {
  final Dio _dio;
  final Dio _refreshDio;
  final TokenStorage _tokenStorage;

  ApiClient({TokenStorage? tokenStorage})
      : _tokenStorage = tokenStorage ?? const TokenStorage(),
        _dio = Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: const Duration(seconds: 20),
            receiveTimeout: const Duration(seconds: 20),
            headers: const {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          ),
        ),
        _refreshDio = Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: const Duration(seconds: 20),
            receiveTimeout: const Duration(seconds: 20),
            headers: const {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          ),
        ) {
    _dio.interceptors.add(
      QueuedInterceptorsWrapper(
        onRequest: _onRequest,
        onError: _onError,
      ),
    );
    if (kDebugMode) {
      _dio.interceptors.add(
        InterceptorsWrapper(
          onError: (err, handler) {
            final status = err.response?.statusCode;
            debugPrint(
              '[DioError] ${err.requestOptions.method} ${err.requestOptions.path} '
              '| type: ${err.type} '
              '| message: ${err.message} '
              '| error: ${err.error}'
              '${status != null ? ' | statusCode: $status' : ''}',
            );
            handler.next(err);
          },
        ),
      );
    }
  }

  Dio get dio => _dio;

  TokenStorage get tokenStorage => _tokenStorage;

  bool _isPublicPath(String path) {
    final lowerPath = path.toLowerCase();
    return ApiConstants.publicPaths.any(
      (publicPath) => lowerPath.contains(publicPath.toLowerCase()),
    );
  }

  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_isPublicPath(options.path)) {
      final token = await _tokenStorage.getToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  Future<void> _onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final alreadyRetried = err.requestOptions.extra['_retried'] == true;

    if (statusCode == 401 &&
        !alreadyRetried &&
        !_isPublicPath(err.requestOptions.path)) {
      final refreshToken = await _tokenStorage.getRefreshToken();

      if (refreshToken == null || refreshToken.isEmpty) {
        await _handleSessionExpired();
        handler.next(err);
        return;
      }

      String? newToken;
      String newRefreshToken = refreshToken;

      try {
        final refreshResponse = await _refreshDio.post(
          ApiConstants.refreshTokenEndpoint,
          data: {'refreshToken': refreshToken},
        );

        final data = refreshResponse.data;
        if (data is Map) {
          final rawToken = data['token'] ?? data['accessToken'];
          if (rawToken != null) {
            newToken = rawToken.toString();
          }
          final rawRefresh = data['refreshToken'];
          if (rawRefresh != null && rawRefresh.toString().isNotEmpty) {
            newRefreshToken = rawRefresh.toString();
          }
        }
      } catch (_) {
        await _handleSessionExpired();
        handler.next(err);
        return;
      }

      if (newToken == null || newToken.isEmpty) {
        await _handleSessionExpired();
        handler.next(err);
        return;
      }

      await _tokenStorage.saveTokens(
        token: newToken,
        refreshToken: newRefreshToken,
      );

      final retryOptions = err.requestOptions;
      retryOptions.headers['Authorization'] = 'Bearer $newToken';
      retryOptions.extra['_retried'] = true;

      try {
        final response = await _refreshDio.fetch(retryOptions);
        handler.resolve(response);
      } on DioException catch (retryError) {
        if (retryError.response?.statusCode == 401) {
          await _handleSessionExpired();
        }
        handler.next(retryError);
      }
      return;
    }

    handler.next(err);
  }

  Future<void> _handleSessionExpired() async {
    await _tokenStorage.clearTokens();
    if (navKey.currentContext != null) {
      goTo(page: const LoginView());
    }
  }

  static ApiException parseError(Object error) {
    if (error is ApiException) {
      return error;
    }
    if (error is DioException) {
      return ApiException.fromDioException(error);
    }
    return const ApiException('An unexpected error occurred.');
  }
}
