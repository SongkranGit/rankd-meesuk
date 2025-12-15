class AppConfig {
  AppConfig._();

  static const String GoogleMapsAPIKey = "AIzaSyBZbBLFNB3c9y3NpdDqwCaxUlUvNN9Fe7M";

  static const ENV = 'dev'; // local , dev , production

  static const API_URL = (ENV == 'production')
      ? 'https://rankdmeesuk.ddc.moph.go.th'
      : (ENV == 'dev')
          ? 'https://rankdmeesuk.ddc.moph.go.th'
          : 'http://localhost:8080';
}
