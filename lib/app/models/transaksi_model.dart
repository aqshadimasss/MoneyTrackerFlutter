class Transaksi {
  final int? id;
  final String judul;
  final int nominal;
  final String tipe; // 'masuk' atau 'keluar'
  final String kategori;
  final DateTime? createdAt;

  Transaksi({
    this.id,
    required this.judul,
    required this.nominal,
    required this.tipe,
    required this.kategori,
    this.createdAt,
  });

  factory Transaksi.fromMap(Map<String, dynamic> map) => Transaksi(
        id: map['id'] as int,
        judul: map['judul'] as String,
        nominal: map['nominal'] as int,
        tipe: map['tipe'] as String,
        kategori: map['kategori'] as String,
        createdAt: map['created_at'] != null
            ? DateTime.parse(map['created_at'] as String)
            : null,
      );

  Map<String, dynamic> toMap() => {
        'judul': judul,
        'nominal': nominal,
        'tipe': tipe,
        'kategori': kategori,
      };
}
```[cite: 3]

#### `lib/app/services/transaksi_service.dart`
```dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/transaksi_model.dart';

class TransaksiService {
  final _db = Supabase.instance.client;
  static const _table = 'transaksi';

  Future<List<Transaksi>> getAll({String keyword = ''}) async {
    var query = _db.from(_table).select();
    if (keyword.isNotEmpty) {
      query = query.ilike('judul', '%$keyword%');
    }
    final data = await query.order('created_at', ascending: false);
    return data.map((e) => Transaksi.fromMap(e)).toList();
  }

  Future<void> create(Transaksi t) => _db.from(_table).insert(t.toMap());

  Future<void> update(Transaksi t) =>
      _db.from(_table).update(t.toMap()).eq('id', t.id!);

  Future<void> delete(int id) => _db.from(_table).delete().eq('id', id);
}
```[cite: 3]

#### `lib/app/routes/app_routes.dart`
```dart
abstract class Routes {
  static const dashboard = '/dashboard';
  static const transaksiForm = '/transaksi-form';
}
```[cite: 2]

#### `lib/app/routes/app_pages.dart`
Sambil menunggu file View & Binding dari Orang 2, 3, dan 4 selesai, pakai `Scaffold` sementara supaya project sudah bisa di-*run* tanpa error:
```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_routes.dart';

// TODO: Buka komentar import di bawah setelah Orang 2 & 3 selesai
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
```[cite: 2]

#### `lib/main.dart`
Inisialisasi **Hive** (buka box `'settings'` untuk Orang 4) dan **Supabase** sebelum `runApp()`[cite: 3, 4]:
```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/config/supabase_config.dart';
import 'app/routes/app_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Inisialisasi Hive (untuk pengaturan lokal di Orang 4)
  await Hive.initFlutter();
  await Hive.openBox('settings');

  // 2. Inisialisasi Supabase (untuk data transaksi)
  await Supabase.initialize(
    url: SupabaseConfig.url,
    publishableKey: SupabaseConfig.publishableKey, // ganti ke anonKey jika error versi
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsBox = Hive.box('settings');
    final isDark = settingsBox.get('darkMode', defaultValue: false) as bool;

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catatan Keuangan',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      initialRoute: AppPages.initial,
      getPages: AppPages.pages,
    );
  }
}
```[cite: 2, 3, 4]

Setelah semua file di atas jadi dan dites `flutter run` tanpa error, kamu bisa langsung *push* ke GitHub supaya Orang 2, 3, dan 4 bisa *pull* dan langsung lanjut di file masing-masing.

Kalau ada error saat setup Supabase atau mau sekalian dibikinkan template file kosong untuk Orang 2–4 biar mereka tinggal isi, kasih tahu saja!