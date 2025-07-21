import 'package:flutter/material.dart';
import 'package:wellness_app/core/config/routes/route_name.dart';
import 'package:wellness_app/features/admin/presentation/screen/admin_dashboard_screen.dart';
import 'package:wellness_app/features/admin/presentation/screen/user_list_screen.dart';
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

  static Route<dynamic> generateRoutes(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case RouteName.signInScreenRoute:
        return MaterialPageRoute(builder: (_) => SignInScreen());

      case RouteName.signUpScreenRoute:
        return MaterialPageRoute(builder: (_) => SignUpScreen());

      case RouteName.contentPreferenceScreenRoute:
        return MaterialPageRoute(builder: (_) => ContentPreferencesScreen());

      case RouteName.exploreScreenRoute:
        return MaterialPageRoute(builder: (_) => ExploreScreen());

      case RouteName.quotesScreenRoute:
        return MaterialPageRoute(builder: (_) => QuotesScreen());

      case RouteName.profileScreenRoute:
        return MaterialPageRoute(builder: (_) => ProfileScreen());

      case RouteName.favoriteQuotesScreenRoute:
        return MaterialPageRoute(builder: (_) => FavoriteQuoteScreen());

      case RouteName.quotesAddScreenRoute:
        return MaterialPageRoute(builder: (_) => QuotesAddScreen());

      case RouteName.categoryAddScreenRoute:
        // Expect args to be a Map<String, dynamic> with isDark and onToggleTheme
        final map = args as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => CategoryAddScreen(
            isDark: map['isDark'] ?? false,
            onToggleTheme: map['onToggleTheme'] ?? (bool _) {},
          ),
        );

      case RouteName.adminDashboardScreenRoute:
        return MaterialPageRoute(builder: (_) => AdminDashboardScreen());

      case RouteName.addHealthTipsScreenRoute:
        return MaterialPageRoute(builder: (_) => AddHealthScreen());

      case RouteName.notificationReminderScreenRoute:
        return MaterialPageRoute(builder: (_) => NotificationReminderScreen());

      case RouteName.userListScreenRoute:
        // Expect args to be a list of users or custom object
        return MaterialPageRoute(
          builder: (_) =>
              UserListScreen(users: args as List<Map<String, dynamic>>),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
