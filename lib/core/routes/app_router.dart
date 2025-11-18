import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppRouter {
  ///Navigator key to navigate between pages
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  ///Scaffold messenger key to show snackbars
  static GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

  static Route createZoomPageRoute(Widget widget) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) => widget,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return child;
      },
    );
  }

  ///Shows a snackbar with a default title as 'Error'
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? showErrorSnackbar([String message = 'Error..']) {
    return scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
        elevation: 1,
        padding: EdgeInsets.zero,
        content: Row(
          children: [
            Container(
              height: 56,
              width: 5,
              decoration: const BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.horizontal(left: Radius.circular(6)),
              ),
            ),
            const SizedBox(width: 24),
            const Icon(Icons.cancel, size: 24, color: Colors.red),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            IconButton(
              onPressed: () {
                scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
              },
              icon: Icon(Icons.close, color: AppColors.textColor.withValues(alpha: .6)),
            ),
          ],
        ),
        backgroundColor: AppColors.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: BorderSide(color: AppColors.textColor.withValues(alpha: 0.06)),
        ),
      ),
    );
  }

  ///Shows a snackbar with a default title as 'Success'
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? showSuccessSnackbar([String message = 'Success']) {
    return scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
        elevation: 1,
        padding: EdgeInsets.zero,
        content: Row(
          children: [
            Container(
              height: 56,
              width: 6,
              decoration: const BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.horizontal(left: Radius.circular(6)),
              ),
            ),
            const SizedBox(width: 24),
            const Icon(Icons.check_circle, size: 24, color: AppColors.primaryColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: AppColors.textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            IconButton(
              onPressed: () {
                scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
              },
              icon: Icon(Icons.close, color: AppColors.textColor.withValues(alpha: 0.6)),
            ),
          ],
        ),
        backgroundColor: AppColors.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: BorderSide(color: AppColors.textColor.withValues(alpha: 0.06)),
        ),
      ),
    );
  }

  ///Wraps the widget in the Route
  static Route<T> getRoute<T>(Widget widget, {RouteSettings? settings, String? name, Object? arguments}) {
    settings ??= RouteSettings(name: name, arguments: arguments);
    return MaterialPageRoute(settings: settings, builder: (_) => widget);
  }

  ///AppRoutes.push(page: PageName())
  ///
  ///It will push the page to the stack
  ///
  ///it's an alternative of Navigator.push()
  ///
  ///without context and route
  ///
  ///this uses navigatorKey
  static Future<T?>? push<T extends Object?>({required Widget page, dynamic arguments}) {
    return navigatorKey.currentState?.push<T>(getRoute(page, arguments: arguments, name: page.toString()));
  }

  static Future<T?>? pushNamed<T extends Object?>({required String name, dynamic arguments}) {
    return navigatorKey.currentState?.pushNamed<T>(name, arguments: arguments);
  }

  ///AppRoutes.pushReplacement(page: PageName())
  ///
  ///It will push the page to the stack
  /// and remove the previous pages
  ///
  static Future<T?>? pushReplacement<T extends Object?, TO extends Object>({
    required Widget page,
    Object? object,
    TO? result,
  }) => navigatorKey.currentState?.pushReplacement<T, TO>(
    getRoute(page, name: page.toString(), arguments: object),
    result: result,
  );

  static Future<T?>? pushReplacementNamed<T extends Object?, TO extends Object>({
    required String name,
    Object? arguments,
    TO? result,
  }) => navigatorKey.currentState?.pushReplacementNamed<T, TO>(name, arguments: arguments, result: result);

  ///AppRoutes.pushNamed(page: PageName())
  ///
  ///It will push the page to the stack
  /// and remove all the previous pages
  static Future<T?>? pushAndRemoveUntil<T extends Object?, TO extends Object>({
    required Widget page,
    bool Function(Route<dynamic>)? predicate,
  }) {
    predicate ??= (p0) => false;
    return navigatorKey.currentState?.pushAndRemoveUntil<T>(
      getRoute(page, name: page.toString(), arguments: page),
      predicate,
    );
  }

  static Future<T?>? pushNamedAndRemoveUntil<T extends Object?, TO extends Object>({
    required String name,
    Object? arguments,
    bool Function(Route<dynamic>)? predicate,
  }) {
    predicate ??= (p0) => false;
    return navigatorKey.currentState?.pushNamedAndRemoveUntil<T>(name, arguments: arguments, predicate);
  }

  ///AppRoutes.pop()
  ///
  ///It will pop the page from the stack
  ///
  static void pop<T extends Object?>([T? results]) => navigatorKey.currentState?.pop<T>(results);

  ///AppRoutes.canPop()
  ///
  ///It will check if the page can be popped
  static bool canPop<T extends Object?>() => navigatorKey.currentState?.canPop() ?? false;

}
