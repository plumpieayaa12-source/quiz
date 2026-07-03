import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:medic_reminder/core/constants/theme.dart';
import 'package:medic_reminder/routes/app_routes.dart';
import 'package:medic_reminder/providers/auth_provider.dart';
import 'package:medic_reminder/providers/medicine_provider.dart';
import 'package:medic_reminder/providers/history_provider.dart';
import 'package:medic_reminder/providers/profile_provider.dart';
import 'package:medic_reminder/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();
  runApp(const MedicReminderApp());
}

class MedicReminderApp extends StatelessWidget {
  const MedicReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..autoLogin()),
        ChangeNotifierProxyProvider<AuthProvider, MedicineProvider>(
          create: (_) => MedicineProvider(),
          update: (_, auth, provider) => provider!..updateUser(auth.currentUserId),
        ),
        ChangeNotifierProxyProvider<AuthProvider, HistoryProvider>(
          create: (_) => HistoryProvider(),
          update: (_, auth, provider) => provider!..updateUser(auth.currentUserId),
        ),
        ChangeNotifierProxyProvider<AuthProvider, ProfileProvider>(
          create: (_) => ProfileProvider(),
          update: (_, auth, provider) => provider!..updateUser(auth.currentUserId),
        ),
      ],
      child: MaterialApp(
        title: 'Pengingat Minum Obat',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: AppRoutes.splash,
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}
