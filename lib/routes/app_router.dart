import 'package:go_router/go_router.dart';
import '../screens/splash_screen.dart';
import '../screens/home_screen.dart';
import '../screens/about_us_screen.dart';
import '../screens/services_screen.dart';
import '../screens/news_screen.dart';
import '../screens/videos_screen.dart';
import '../screens/protected_areas_screen.dart';
import '../screens/protected_areas_map_screen.dart';
import '../screens/environmental_measures_screen.dart';
import '../screens/team_screen.dart';
import '../screens/developer_team_screen.dart';

import '../screens/video_detail_screen.dart';
import '../screens/volunteer_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/forgot_password_screen.dart';
import '../screens/authenticated/regulations_screen.dart';
import '../screens/authenticated/report_damage_screen.dart';
import '../screens/authenticated/my_reports_screen.dart';
import '../screens/authenticated/change_password_screen.dart';
import '../screens/authenticated/reports_map_screen.dart';
import '../models/video_model.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      // Splash Screen
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Main Navigation Routes
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/about-us',
        builder: (context, state) => const AboutUsScreen(),
      ),
      GoRoute(
        path: '/services',
        builder: (context, state) => const ServicesScreen(),
      ),
      GoRoute(
        path: '/news',
        builder: (context, state) => const NewsScreen(),
      ),
      GoRoute(
        path: '/videos',
        builder: (context, state) => const VideosScreen(),
      ),
      GoRoute(
        path: '/protected-areas',
        builder: (context, state) => const ProtectedAreasScreen(),
      ),
      GoRoute(
        path: '/protected-areas-map',
        builder: (context, state) => const ProtectedAreasMapScreen(),
      ),
      GoRoute(
        path: '/environmental-measures',
        builder: (context, state) => const EnvironmentalMeasuresScreen(),
      ),
      GoRoute(
        path: '/team',
        builder: (context, state) => const TeamScreen(),
      ),
      GoRoute(
        path: '/volunteer',
        builder: (context, state) => const VolunteerScreen(),
      ),
      GoRoute(
        path: '/developer-team',
        builder: (context, state) => const DeveloperTeamScreen(),
      ),

      GoRoute(
        path: '/video-detail',
        builder: (context, state) {
          final video = state.extra as VideoModel;
          return VideoDetailScreen(video: video);
        },
      ),
      
      // Authentication Routes
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      
      // Authenticated Routes
      GoRoute(
        path: '/regulations',
        builder: (context, state) => const RegulationsScreen(),
      ),
      GoRoute(
        path: '/report-damage',
        builder: (context, state) => const ReportDamageScreen(),
      ),
      GoRoute(
        path: '/my-reports',
        builder: (context, state) => const MyReportsScreen(),
      ),
      GoRoute(
        path: '/change-password',
        builder: (context, state) => const ChangePasswordScreen(),
      ),
      GoRoute(
        path: '/reports-map',
        builder: (context, state) => const ReportsMapScreen(),
      ),
    ],
  );
}