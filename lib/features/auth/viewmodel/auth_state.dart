import 'package:equatable/equatable.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class RegisterSuccess extends AuthState {
  final String countryCode;
  final String phoneNumber;

  const RegisterSuccess({
    required this.countryCode,
    required this.phoneNumber,
  });

  @override
  List<Object?> get props => [countryCode, phoneNumber];
}

class VerifyOtpSuccess extends AuthState {
  final bool hasTokens;

  const VerifyOtpSuccess({required this.hasTokens});

  @override
  List<Object?> get props => [hasTokens];
}

class ResendOtpSuccess extends AuthState {
  const ResendOtpSuccess();
}

class LoginSuccess extends AuthState {
  const LoginSuccess();
}

class LoginNotVerified extends AuthState {
  final String countryCode;
  final String phoneNumber;
  final String message;

  const LoginNotVerified({
    required this.countryCode,
    required this.phoneNumber,
    required this.message,
  });

  @override
  List<Object?> get props => [countryCode, phoneNumber, message];
}

class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}
