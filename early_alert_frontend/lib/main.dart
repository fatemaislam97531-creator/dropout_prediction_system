import 'package:earlyalert/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/welcome_screen.dart';
import 'screens/signin_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/assessment_screen.dart';
import 'screens/result_screen.dart';
import 'screens/guidance_screen.dart';
import 'screens/mentor_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/profile_screen.dart';
import 'models/student_model.dart';
import 'services/prediction_service.dart';

void main() async{

//firebase initialization
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  
  runApp(const EarlyAlertApp());
}

class EarlyAlertApp extends StatelessWidget {
  const EarlyAlertApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EarlyAlert',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/welcome',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/welcome':
            return _fadeRoute(const WelcomeScreen(), settings);
          case '/signin':
            return _fadeRoute(const SignInScreen(), settings);
          case '/signup':
            return _fadeRoute(const SignUpScreen(), settings);
          case '/dashboard':
            return _fadeRoute(const DashboardScreen(), settings);
          case '/admin':
            return _fadeRoute(const AdminDashboardScreen(), settings);
          case '/assessment':
            return _fadeRoute(const AssessmentScreen(), settings);
          case '/result':
            final args = settings.arguments as Map<String, dynamic>?;
            final student = args?['student'] as StudentModel?;
            final result = args?['result'] as PredictionResult?;
            return _fadeRoute(
              ResultScreen(student: student, result: result),
              settings,
            );
          case '/guidance':
            final args = settings.arguments as Map<String, dynamic>?;
            final student = args?['student'] as StudentModel?;
            return _fadeRoute(GuidanceScreen(student: student), settings);
          case '/mentor':
            return _fadeRoute(const MentorScreen(), settings);
          case '/progress':
            return _fadeRoute(const ProgressScreen(), settings);
          case '/profile':
            return _fadeRoute(const ProfileScreen(), settings);
          default:
            return _fadeRoute(const WelcomeScreen(), settings);
        }
      },
    );
  }

  PageRoute _fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, anim, __, child) =>
          FadeTransition(opacity: anim, child: child),
      transitionDuration: const Duration(milliseconds: 280),
    );
  }
}
