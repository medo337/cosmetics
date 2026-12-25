import 'package:cosmetics_1/core/network/api_client.dart';
import 'package:cosmetics_1/core/network/api_constants.dart';
import 'package:cosmetics_1/core/network/api_exception.dart';

class AuthRepository {
  final ApiClient _apiClient;

  AuthRepository({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<void> register({
    required String username,
    required String countryCode,
    required String phoneNumber,
    required String email,
    required String password,
  }) async {
    try {
      await _apiClient.dio.post(
        ApiConstants.registerEndpoint,
        data: {
          'username': username,
          'countryCode': countryCode,
          'phoneNumber': phoneNumber,
          'email': email,
          'password': password,
        },
      );
    } catch (e) {
      throw ApiClient.parseError(e);
    }
  }

  Future<bool> verifyOtp({
    required String countryCode,
    required String phoneNumber,
    required String otpCode,
  }) async {
    try {
      final response = await _apiClient.dio.post(
        ApiConstants.verifyOtpEndpoint,
        data: {
          'countryCode': countryCode,
          'phoneNumber': phoneNumber,
          'otpCode': otpCode,
        },
      );

      final data = response.data;
      if (data is Map) {
        final token = data['token'];
        final refreshToken = data['refreshToken'];
        if (token is String &&
            token.isNotEmpty &&
            refreshToken is String &&
            refreshToken.isNotEmpty) {
          await _apiClient.tokenStorage.saveTokens(
            token: token,
            refreshToken: refreshToken,
          );
          return true;
        }
      }
      return false;
    } catch (e) {
      throw ApiClient.parseError(e);
    }
  }

  Future<void> resendOtp({
    required String countryCode,
    required String phoneNumber,
  }) async {
    try {
      await _apiClient.dio.post(
        ApiConstants.resendOtpEndpoint,
        data: {
          'countryCode': countryCode,
          'phoneNumber': phoneNumber,
        },
      );
    } catch (e) {
      throw ApiClient.parseError(e);
    }
  }

  Future<void> login({
    required String countryCode,
    required String phoneNumber,
    required String password,
  }) async {
    try {
      final response = await _apiClient.dio.post(
        ApiConstants.loginEndpoint,
        data: {
          'countryCode': countryCode,
          'phoneNumber': phoneNumber,
          'password': password,
        },
      );

      final data = response.data;
      if (data is Map) {
        final token = data['token'];
        final refreshToken = data['refreshToken'];
        if (token is String &&
            token.isNotEmpty &&
            refreshToken is String &&
            refreshToken.isNotEmpty) {
          await _apiClient.tokenStorage.saveTokens(
            token: token,
            refreshToken: refreshToken,
          );
          return;
        }
      }
      throw const ApiException('Invalid login response from server.');
    } catch (e) {
      throw ApiClient.parseError(e);
    }
  }
}
