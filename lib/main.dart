import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

// Providers
import 'providers/pengajuan_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/notifikasi_provider.dart';
import 'providers/absensi_provider.dart';

// Screens - Auth
import 'screens/auth/login_screen.dart';

// Karyawan
import 'screens/karyawan/dashboard_karyawan.dart';
import 'screens/karyawan/absensi_screen.dart';
import 'screens/karyawan/notifikasi_screen.dart';
import 'screens/karyawan/pengajuan_screen.dart';
import 'screens/karyawan/form_pengajuan.dart';
import 'screens/karyawan/karyawan_profile_screen.dart';

// Admin
import 'screens/admin/dashboard_admin.dart';
import 'screens/admin/persetujuan_screen.dart';
import 'screens/admin/data_karyawan.dart';
import 'screens/admin/admin_profile_screen.dart';
import 'screens/admin/create_warning_letter.dart';
import 'screens/admin/surat_peringatan_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PengajuanProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => NotifikasiProvider()),
        ChangeNotifierProvider(create: (_) => AbsensiProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'HRFLO',

        /// 🎨 THEME LEVEL STARTUP
        theme: ThemeData(
          useMaterial3: true,

          /// 🎨 Color System
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6D40D4),
            brightness: Brightness.light,
          ),

          /// 🔤 FONT PREMIUM
          textTheme: GoogleFonts.poppinsTextTheme(),

          /// 🧱 BACKGROUND
          scaffoldBackgroundColor: const Color(0xFFF6F8FC),

          /// 🔝 APPBAR
          appBarTheme: const AppBarTheme(
            elevation: 0,
            centerTitle: true,
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.black,
          ),

          /// 🧾 INPUT
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),

          /// 💎 CARD
          cardTheme: CardThemeData(
            color: Colors.white,
            elevation: 2,
            shadowColor: Colors.black.withOpacity(0.05),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),

          /// 🔘 BUTTON
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4A6CF7),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),

        /// 🔁 ROUTING
        initialRoute: '/',

        routes: {
          // 🔐 Auth
          '/': (context) => const LoginScreen(),

          // 👨‍💼 Karyawan
          '/dashboard_karyawan': (context) => const DashboardKaryawan(),
          '/absensi': (context) => const AbsensiScreen(),
          '/pengajuan': (context) => const PengajuanScreen(),
          '/form_pengajuan': (context) => const FormPengajuan(),
          '/notifikasi': (context) => const NotifikasiScreen(),

          // 🧑‍💻 Admin
          '/dashboard_admin': (context) => const DashboardAdmin(),
          '/persetujuan': (context) => const PersetujuanScreen(),
          '/data_karyawan': (context) => const DataKaryawan(),
          '/admin_profile': (context) => const AdminProfileScreen(),
          '/karyawan_profile': (context) => const KaryawanProfileScreen(),
          '/surat_peringatan': (context) => const SuratPeringatanScreen(),
          '/buat_sp': (context) => const CreateWarningLetter(),
        },
      ),
    );
  }
}