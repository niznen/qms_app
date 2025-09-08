// ==================== lib/main.dart (UPDATED FOR INSTRUCTOR SUPPORT) ====================
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/instructor_home_screen.dart';
import 'providers/auth_provider.dart';
import 'providers/student_provider.dart';
import 'providers/instructor_provider.dart';
import 'providers/language_provider.dart';
import 'utils/app_theme.dart';
import 'utils/app_localizations.dart';

void main() {
  runApp(const QMSApp());
}

class QMSApp extends StatelessWidget {
  const QMSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => StudentProvider()),
        ChangeNotifierProvider(create: (_) => InstructorProvider()),
      ],
      child: Consumer<LanguageProvider>(
        builder: (context, languageProvider, child) {
          return MaterialApp(
            title: 'QMS Portal',
            debugShowCheckedModeBanner: false,
            
            // Localization Configuration
            locale: languageProvider.currentLocale,
            localizationsDelegates: const [
              AppLocalizationsDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en', 'US'),
              Locale('ar', 'SA'),
            ],
            
            // Theme Configuration with RTL support
            theme: AppTheme.getLightTheme(languageProvider.currentLocale),
            darkTheme: AppTheme.getDarkTheme(languageProvider.currentLocale),
            themeMode: ThemeMode.system,
            
            // Route Configuration
            home: const SplashScreen(),
            routes: {
              '/login': (context) => const LoginScreen(),
              '/home': (context) => const AuthenticatedHome(),
              '/student_home': (context) => const HomeScreen(),
              '/instructor_home': (context) => const InstructorHomeScreen(),
            },
            
            // Handle unknown routes
            onUnknownRoute: (settings) {
              return MaterialPageRoute(
                builder: (context) => const AuthenticatedHome(),
              );
            },
            
            // RTL Builder for Arabic
            builder: (context, child) {
              final locale = Localizations.localeOf(context);
              final isRTL = locale.languageCode == 'ar';
              
              return Directionality(
                textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}

class AuthenticatedHome extends StatelessWidget {
  const AuthenticatedHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        if (!authProvider.isAuthenticated) {
          // Redirect to login if not authenticated
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.of(context).pushReplacementNamed('/login');
          });
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Route based on user type
        switch (authProvider.userType) {
          case UserType.student:
            return const HomeScreen();
          case UserType.instructor:
            return const InstructorHomeScreen();
          default:
            // Default to student home if user type is null
            return const HomeScreen();
        }
      },
    );
  }
}