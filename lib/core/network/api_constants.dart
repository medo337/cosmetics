class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://cosmatics.growfet.com';
  static const String registerEndpoint = '/api/Auth/register';
  static const String verifyOtpEndpoint = '/api/Auth/verify-otp';
  static const String resendOtpEndpoint = '/api/Auth/resend-otp';
  static const String loginEndpoint = '/api/Auth/login';
  static const String refreshTokenEndpoint = '/api/Auth/refresh-token';
  static const String slidersEndpoint = '/api/Sliders';
  static const String categoriesEndpoint = '/api/Categories';
  static const String productsEndpoint = '/api/Products';

  static const List<String> publicPaths = [
    'login',
    'register',
    'verify-otp',
    'resend-otp',
    'forgot-password',
    'reset-password',
    'countries',
    'categories',
    'sliders',
    'refresh-token',
  ];
}
