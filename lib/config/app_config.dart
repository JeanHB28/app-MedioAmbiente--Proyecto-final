class AppConfig {
  static const String appName = 'Ministerio de Medio Ambiente RD';
  static const String appVersion = '1.0.0';

  static const String baseUrl = 'https://adamix.net/medioambiente/';
  static const String apiDocUrl = 'https://adamix.net/medioambiente/docx/';

  static const String serviciosEndpoint = 'servicios';
  static const String noticiasEndpoint = 'noticias';
  static const String videosEndpoint = 'videos';
  static const String areasProtegidasEndpoint = 'areas_protegidas';
  static const String medidasAmbientalesEndpoint = 'medidas';
  static const String equipoEndpoint = 'equipo';

  static const String voluntariosEndpoint = 'voluntarios';

  static const String authRegisterEndpoint = 'auth/register';
  static const String authLoginEndpoint = 'auth/login';
  static const String authRecoverEndpoint = 'auth/recover';
  static const String authResetEndpoint = 'auth/reset';

  static const String normativasEndpoint = 'normativas';
  static const String reportesEndpoint = 'reportes';
  static const String misReportesEndpoint = 'reportes/usuario';

  static const List<String> videoCategories = [
    'reciclaje',
    'conservacion',
    'cambio_climatico',
    'biodiversidad',
  ];

  static const List<String> areaProtegidaTypes = [
    'parque_nacional',
    'reserva_cientifica',
    'monumento_natural',
    'refugio_vida_silvestre',
  ];

  static const List<String> reporteEstados = [
    'pendiente',
    'en_proceso',
    'resuelto',
    'rechazado',
  ];

  static const Map<String, dynamic> developerTeam = {
    'teamName': 'Equipo de Desarrollo',
    'members': [
      {
        'name': 'Jean Carlos Hirujo',
        'photo': 'assets/images/Jean.png',
        'matricula': '2018-6036',
        'phone': '829-505-2890',
        'telegram': '@jenco1990',
      },
      {
        'name': 'Gabriel Nuñez',
        'photo': 'assets/images/gabriel.jpg',
        'matricula': '2023-1871',
        'phone': '829-978-0514',
        'telegram': '@ChicoFiebre',
      },
      {
        'name': 'Elian Ramos',
        'photo': 'assets/images/elian.jpg',
        'matricula': '2022-1019',
        'phone': '849-207-2265',
        'telegram': '@elian',
      },
    ],
  };

  static const Map<String, int> appColors = {
    'primary': 0xFF2E7D32,
    'secondary': 0xFF4CAF50,
    'accent': 0xFF8BC34A,
    'error': 0xFFD32F2F,
    'warning': 0xFFFF9800,
    'info': 0xFF2196F3,
  };
}
