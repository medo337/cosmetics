import 'package:cosmetics_1/core/utils/helper_methods.dart';
import 'package:cosmetics_1/core/network/api_exception.dart';
import 'package:cosmetics_1/features/auth/data/auth_repository.dart';
import 'package:cosmetics_1/features/auth/viewmodel/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;

  AuthCubit({AuthRepository? repository})
      : _repository = repository ?? AuthRepository(),
        super(const AuthInitial());

  Future<void> register({
    required String username,
    required String countryCode,
    required String phoneNumber,
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    final normalizedPhone = normalizePhone(phoneNumber);
    try {
      await _repository.register(
        username: username.trim(),
        countryCode: countryCode,
        phoneNumber: normalizedPhone,
        email: email.trim(),
        password: password,
      );
      emit(
        RegisterSuccess(
          countryCode: countryCode,
          phoneNumber: normalizedPhone,
        ),
      );
    } on ApiException catch (e) {
      emit(AuthError(e.message));
    } catch (_) {
      emit(const AuthError('Failed to create account. Please try again.'));
    }
  }

  Future<void> verifyOtp({
    required String countryCode,
    required String phoneNumber,
    required String otpCode,
  }) async {
    emit(const AuthLoading());
    final normalizedPhone = normalizePhone(phoneNumber);
    try {
      final hasTokens = await _repository.verifyOtp(
        countryCode: countryCode,
        phoneNumber: normalizedPhone,
        otpCode: otpCode.trim(),
      );
      emit(VerifyOtpSuccess(hasTokens: hasTokens));
    } on ApiException catch (e) {
      emit(AuthError(e.message));
    } catch (_) {
      emit(const AuthError('Verification failed. Please try again.'));
    }
  }

  Future<void> resendOtp({
    required String countryCode,
    required String phoneNumber,
  }) async {
    final normalizedPhone = normalizePhone(phoneNumber);
    try {
      await _repository.resendOtp(
        countryCode: countryCode,
        phoneNumber: normalizedPhone,
      );
      emit(const ResendOtpSuccess());
    } on ApiException catch (e) {
      emit(AuthError(e.message));
    } catch (_) {
      emit(const AuthError('Failed to resend code. Please try again.'));
    }
  }

  Future<void> login({
    required String countryCode,
    required String phoneNumber,
    required String password,
  }) async {
    emit(const AuthLoading());
    final normalizedPhone = normalizePhone(phoneNumber);
    try {
      await _repository.login(
        countryCode: countryCode,
        phoneNumber: normalizedPhone,
        password: password,
      );
      emit(const LoginSuccess());
    } on ApiException catch (e) {
      if (e.message.toLowerCase().contains('not verified')) {
        try {
          await _repository.resendOtp(
            countryCode: countryCode,
            phoneNumber: normalizedPhone,
          );
        } catch (_) {}
        emit(
          LoginNotVerified(
            countryCode: countryCode,
            phoneNumber: normalizedPhone,
            message: e.message,
          ),
        );
      } else {
        emit(AuthError(e.message));
      }
    } catch (_) {
      emit(const AuthError('Login failed. Please try again.'));
    }
  }
}
