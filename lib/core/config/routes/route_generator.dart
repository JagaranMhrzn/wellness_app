import 'package:flutter/material.dart';
import 'package:wellness_app/core/config/routes/route_name.dart';
import 'package:wellness_app/features/admin/presentation/screen/admin_dashboard_screen.dart';
import 'package:wellness_app/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:wellness_app/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:wellness_app/features/explore/presentation/screen/explore_screen.dart';
import 'package:wellness_app/features/preferences/presentation/screen/content_preference_screen.dart';
import 'package:wellness_app/features/profile/presentation/screen/add_health_tips.dart';
import 'package:wellness_app/features/profile/presentation/screen/category_add_screen.dart';
import 'package:wellness_app/features/profile/presentation/screen/favorite_quote_screen.dart';
import 'package:wellness_app/features/profile/presentation/screen/notification_reminder_screen.dart';
import 'package:wellness_app/features/profile/presentation/screen/profile_screen.dart';
import 'package:wellness_app/features/profile/presentation/screen/quotes_add_screen.dart';
import 'package:wellness_app/features/quotes/presentation/screens/quotes_screen.dart';

class RouteGenerator {
  RouteGenerator._();

  static Map<String, WidgetBuilder> get routes => {
    RouteName.signInScreenRoute: (ctx) => SignInScreen(),
    RouteName.signUpScreenRoute: (ctx) => SignUpScreen(),
    RouteName.contentPreferenceScreenRoute: (ctx) => ContentPreferencesScreen(),
    RouteName.exploreScreenRoute: (ctx) => ExploreScreen(),
    RouteName.quotesScreenRoute: (ctx) => QuotesScreen(),
    RouteName.profileScreenRoute: (ctx) => ProfileScreen(),
    RouteName.favoriteQuotesScreenRoute: (ctx) => FavoriteQuoteScreen(),
    RouteName.quotesAddScreenRoute: (ctx) => QuotesAddScreen(),
    RouteName.categoryAddScreenRoute: (ctx) =>
        CategoryAddScreen(isDark: true, onToggleTheme: (v) {}),
    RouteName.adminDashboardScreenRoute: (ctx) => AdminDashboardScreen(),
    RouteName.addHealthTipsScreenRoute: (ctx) => AddHealthScreen(),
    RouteName.notificationReminderScreenRoute: (ctx) =>
        NotificationReminderScreen(),
  };
}
