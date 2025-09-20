import 'package:flutter/material.dart';
import '../presentation/report_issue/report_issue.dart';
import '../presentation/home_dashboard/home_dashboard.dart';
import '../presentation/my_reports/my_reports.dart';
import '../presentation/admin_map_view/admin_map_view.dart';
import '../presentation/complaint_detail/complaint_detail.dart';
import '../presentation/admin_dashboard/admin_dashboard.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String reportIssue = '/report-issue';
  static const String homeDashboard = '/home-dashboard';
  static const String myReports = '/my-reports';
  static const String adminMapView = '/admin-map-view';
  static const String complaintDetail = '/complaint-detail';
  static const String adminDashboard = '/admin-dashboard';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const ReportIssue(),
    reportIssue: (context) => const ReportIssue(),
    homeDashboard: (context) => const HomeDashboard(),
    myReports: (context) => const MyReports(),
    adminMapView: (context) => const AdminMapView(),
    complaintDetail: (context) => const ComplaintDetail(),
    adminDashboard: (context) => const AdminDashboard(),
    // TODO: Add your other routes here
  };
}
