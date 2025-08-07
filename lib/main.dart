import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:wellness_app/core/config/routes/route_generator.dart';
import 'package:wellness_app/core/services/fcm_services.dart';
import 'package:wellness_app/features/quotes/presentation/providers/quotes_provider.dart';
import 'package:wellness_app/features/theme/theme_provider.dart';

import 'core/config/routes/route_name.dart';
import 'core/services/notification_service.dart';

@pragma('vm:entry-point')
Future<void> firebaseBackgroundMessagingHandler(RemoteMessage message) async {
  log("firebaseBackgroundMessagingHandler main: $message");
  await Firebase.initializeApp();
  NotificationService().initializeLocalNotifications();
  NotificationService().showNotification(message: message);
}

void main() async {
  WidgetsBinding _ = WidgetsFlutterBinding.ensureInitialized();
  final FCMServices fcmServices = FCMServices();
  await Firebase.initializeApp();
  NotificationService().initializeLocalNotifications();
  await fcmServices.initializeCloudMessaging();
  fcmServices.listenFCMMessage(firebaseBackgroundMessagingHandler);
  String? fcmToken = await fcmServices.getFCMToken();
  log("fcm token: $fcmToken");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (ctx) => ThemeProvider()),
        ChangeNotifierProvider(create: (ctx) => QuotesProvider()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, Widget? child) {
          return Consumer<ThemeProvider>(
            builder:
                (
                  BuildContext context,
                  ThemeProvider themeProvider,
                  Widget? child,
                ) {
                  log("current theme mode: ${themeProvider.isDarkMode}");
                  return MaterialApp(
                    themeMode: themeProvider.isDarkMode
                        ? ThemeMode.dark
                        : ThemeMode.light,
                    //light theme
                    theme: ThemeData(
                      fontFamily: 'Poppins',
                      scaffoldBackgroundColor: Colors.black,
                      colorScheme: ColorScheme.dark(
                        secondary: Color(0xFF262626),
                      ),
                      iconButtonTheme: IconButtonThemeData(
                        style: ButtonStyle(
                          iconColor: WidgetStateProperty.all(Colors.white),
                        ),
                      ),
                      iconTheme: IconThemeData(color: Colors.white),
                      appBarTheme: AppBarTheme(
                        backgroundColor: Colors.black,
                        titleTextStyle: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                      bottomSheetTheme: BottomSheetThemeData(
                        backgroundColor: Colors.black,
                        elevation: 3,
                      ),
                      inputDecorationTheme: const InputDecorationTheme(
                        filled: true,
                        fillColor: Color(0xFF1E1E1E),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                      timePickerTheme: const TimePickerThemeData(
                        backgroundColor: Color(0xFF1E1E1E),
                        // hourMinuteTextColor: Colors.white,
                        hourMinuteTextColor: Color(0xFF1E1E1E),
                        hourMinuteColor: Colors.grey,
                        dayPeriodTextColor: Colors.white70,
                        dialBackgroundColor: Colors.black,
                        dialHandColor: Colors.white,
                        dialTextColor: Colors.white,
                        entryModeIconColor: Colors.white,
                        helpTextStyle: TextStyle(color: Colors.white),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(24)),
                        ),
                      ),
                      textTheme: const TextTheme(
                        bodyMedium: TextStyle(color: Colors.white),
                      ),
                      hoverColor: Colors.transparent,
                    ),
                    // dark theme
                    darkTheme: ThemeData(
                      fontFamily: 'Poppins',
                      scaffoldBackgroundColor: Colors.white,
                      colorScheme: ColorScheme.dark(
                        // secondary: Color(0xFF262626),
                        secondary: Colors.white,
                      ),
                      iconButtonTheme: IconButtonThemeData(
                        style: ButtonStyle(
                          iconColor: WidgetStateProperty.all(Colors.red),
                        ),
                      ),
                      iconTheme: IconThemeData(color: Colors.red),
                      appBarTheme: AppBarTheme(
                        backgroundColor: Colors.white,
                        titleTextStyle: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                      bottomSheetTheme: BottomSheetThemeData(
                        backgroundColor: Colors.white,
                        elevation: 3,
                      ),
                      inputDecorationTheme: const InputDecorationTheme(
                        filled: true,
                        // fillColor: Color(0xFF1E1E1E),
                        fillColor: Colors.red,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                      timePickerTheme: const TimePickerThemeData(
                        // backgroundColor: Color(0xFF1E1E1E),
                        backgroundColor: Colors.white,
                        // hourMinuteTextColor: Colors.white,
                        hourMinuteTextColor: Color(0xFF1E1E1E),
                        hourMinuteColor: Colors.grey,
                        dayPeriodTextColor: Colors.white70,
                        dialBackgroundColor: Colors.white,
                        dialHandColor: Colors.white,
                        dialTextColor: Colors.white,
                        entryModeIconColor: Colors.white,
                        helpTextStyle: TextStyle(color: Colors.white),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(24)),
                        ),
                      ),
                      textTheme: const TextTheme(
                        bodyMedium: TextStyle(color: Colors.white),
                      ),
                      hoverColor: Colors.transparent,
                    ),
                    title: 'Well',
                    initialRoute: RouteName.signInScreenRoute,
                    onGenerateRoute: RouteGenerator.generateRoutes,
                    debugShowCheckedModeBanner: false,
                  );
                },
          );
        },
      ),
    );
  }
}
