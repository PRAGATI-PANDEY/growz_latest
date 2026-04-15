
import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/login_page.dart';
import '../screens/forgot_password_page.dart';
import '../screens/otp_page.dart';
import '../screens/change_password_page.dart';
import '../screens/password_change_successfully.dart';
import '../screens/dashboard_page.dart';

import '../screens/report_page.dart';
import '../screens/summary_page.dart';
import '../screens/pending_work.dart'; 

class Routes {
  static const splash = '/';
  static const login = '/login';
  static const forgotPassword = '/forgot-password';
  static const otp = '/otp';
  static const changePassword = '/change-password';
  static const passwordChanged = '/password-changed';
  static const dashboard = '/dashboard';
  static const department = '/department';
  static const report = '/report';
  static const summary = '/summary';
  static const pendingWork = '/pending-work';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      splash: (context) => SplashScreen(),
      login: (context) => LoginPage(),
      forgotPassword: (context) => ForgotPasswordPage(),
      otp: (context) => OtpPage(),
      changePassword: (context) => ChangePasswordPage(),
      passwordChanged: (context) => PasswordChangeSuccessfullyPage(),
      dashboard: (context) => DashboardContent(),

       report: (context) => ReportPage(),
      summary: (context) => SummaryPage(),
      pendingWork: (context) => PendingWorkPage(),
    };
  }
}
