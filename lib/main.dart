import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  // 1. Pastikan inisialisasi Flutter sudah siap
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inisialisasi Supabase secara langsung
  // Ganti URL dan ANON KEY sesuai dengan yang ada di Dashboard Supabase Anda (Settings > API)
  await Supabase.initialize(
    url: 'https://cccggcbrgxfgaxmwsbma.supabase.co', // Ganti dengan Project URL Anda
    anonKey: 'sb_publishable_v1Qm9Qw45AK6AGtCRKRMEw_lJkSifaI', // Ganti dengan Anon Key Anda
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Peminjaman',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Menggunakan Placeholder sementara agar tidak error "SplashScreen not found"
      home: const LoginTestPage(),
    );
  }
}

// Halaman sederhana untuk ngetes koneksi
class LoginTestPage extends StatelessWidget {
  const LoginTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Koneksi Supabase")),
      body: Center(
        child: Text(
          Supabase.instance.client.auth.currentUser == null 
              ? "Tersambung ke Supabase!\nSilakan buat halaman Login." 
              : "User sudah login",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}