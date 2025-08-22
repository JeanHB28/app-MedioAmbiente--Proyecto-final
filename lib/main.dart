import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_config.dart';
import 'config/theme.dart';
import 'routes/app_router.dart';
import 'providers/api_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/reportes_provider.dart';
import 'widgets/no_tooltip_wrapper.dart';

void main() {
  runApp(const MedioAmbienteApp());
}

class MedioAmbienteApp extends StatefulWidget {
  const MedioAmbienteApp({super.key});

  @override
  State<MedioAmbienteApp> createState() => _MedioAmbienteAppState();
}

class _MedioAmbienteAppState extends State<MedioAmbienteApp> {
  late ApiProvider _apiProvider;
  late AuthProvider _authProvider;
  late ReportesProvider _reportesProvider;

  @override
  void initState() {
    super.initState();
    _apiProvider = ApiProvider();
    _authProvider = AuthProvider();
    _reportesProvider = ReportesProvider();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _authProvider.initAuth();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _apiProvider),
        ChangeNotifierProvider.value(value: _authProvider),
        ChangeNotifierProvider.value(value: _reportesProvider),
      ],
      child: MaterialApp.router(
        title: AppConfig.appName,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          return NoDebugTooltipApp(
            child: MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: MediaQuery.of(context).textScaler,
              ),
              child: child!,
            ),
          );
        },
      ),
    );
  }
}