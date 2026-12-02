import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_routes.dart';

// Buka komentar di bawah setelah Orang 2 & 3 selesai membuat file-nya:
// import '../bindings/dashboard_binding.dart';
// import '../bindings/transaksi_form_binding.dart';
// import '../views/dashboard/dashboard_view.dart';
// import '../views/transaksi_form_view.dart';

class AppPages {
  static const initial = Routes.dashboard;

  static final pages = [
    GetPage(
      name: Routes.dashboard,
      page: () => const Scaffold(
        body: Center(child: Text('Placeholder Dashboard (Orang 2)')),
      ),
      // binding: DashboardBinding(),
    ),
    GetPage(
      name: Routes.transaksiForm,
      page: () => const Scaffold(
        body: Center(child: Text('Placeholder Form (Orang 3)')),
      ),
      // binding: TransaksiFormBinding(),
    ),
  ];
}