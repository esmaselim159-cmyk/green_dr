import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import Data Layer (SQLite & Repository)
import 'data/dao/user_dao.dart';
import 'data/repository/user_repository.dart';

// Import Business/Logic Layer (Providers)
import 'logic/provider/auth_provider.dart';
import 'logic/provider/plant_provider.dart';
import 'logic/provider/theme_provider.dart';
import 'logic/provider/language_provider.dart';

// Import UI/Theme Layer
import 'core/theme.dart';
import 'ui/screens/login_screen.dart';
import 'ui/screens/register_screen.dart';
import 'ui/screens/home_screen.dart';
import 'ui/screens/my_plants_screen.dart';
import 'ui/screens/profile_screen.dart';
import 'ui/screens/faq_screen.dart';
import 'ui/screens/privacy_policy_screen.dart';
import 'ui/screens/result_screen.dart';
import 'ui/screens/main_wrapper.dart';

void main() {
  runApp(
    /*
     * Global State Management using MultiProvider.
     * Initializes and provides all necessary app-level states (ChangeNotifiers)
     * making them accessible across the entire widget tree.
     */
    MultiProvider(
      providers: [
        /*
         * Dependency Injection (DI) implementation.
         * Instantiates UserDao, injects it into UserRepository, and passes the
         * repository to AuthProvider to secure safe database operations.
         */
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            userRepository: UserRepository(userDao: UserDao()),
          ),
        ),
        ChangeNotifierProvider(create: (_) => PlantProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    /*
     * Listens to ThemeProvider changes globally.
     * Triggers a widget rebuild whenever the user toggles between dark and light modes.
     */
    final themeProvider = Provider.of<ThemeProvider>(context);

    /*
     * Application Root Configuration.
     * Defines global settings including theme configurations, localization,
     * initial route landing page, and the application routing table.
     */
    return MaterialApp(
      title: 'GreenDr',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,

      home: const LoginScreen(),

      // Application Declarative Routing Table
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/main': (context) => const MainWrapper(),
        '/home': (context) => const HomeScreen(),
        '/my-plants': (context) => const MyPlantsScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/result': (context) => const ResultScreen(),
        '/faq': (context) => const FAQScreen(),
        '/privacy-policy': (context) => const PrivacyPolicyScreen(),
      },
    );
  }
}