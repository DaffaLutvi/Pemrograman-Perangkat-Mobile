import 'package:flutter/material.dart';

import 'data/repositories/transaksi_repository.dart';
import 'ui/kas/home_screen.dart';
import 'ui/kas/kas_view_model.dart';

void main() {
  runApp(const NusaKasApp());
}

class NusaKasApp extends StatelessWidget {
  const NusaKasApp({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = KasViewModel(TransaksiRepository());
    return MaterialApp(
      title: 'NusaKas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087F68),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F7F6),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          scrolledUnderElevation: 0,
          foregroundColor: Color(0xFF1F302D),
          titleTextStyle: TextStyle(
            color: Color(0xFF1F302D),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF087F68),
          foregroundColor: Colors.white,
          elevation: 4,
          shape: StadiumBorder(),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          labelStyle: TextStyle(color: Color(0xFF71807C)),
          hintStyle: TextStyle(color: Color(0xFFADB8B4)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            borderSide: BorderSide(color: Color(0xFF087F68), width: 1.5),
          ),
        ),
      ),
      home: HomeScreen(viewModel: viewModel),
    );
  }
}
