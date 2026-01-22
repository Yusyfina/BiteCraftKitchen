import 'package:flutter/material.dart';

import 'package:pesanmakan/screens/tampilan_awal.dart';
import 'package:pesanmakan/screens/autentifikasi/masuk.dart';
import 'package:pesanmakan/screens/autentifikasi/lupa_kata_sandi.dart';
import 'package:pesanmakan/screens/autentifikasi/lupa_kata_sandi2.dart';
import 'package:pesanmakan/screens/autentifikasi/buat_akun.dart';
import 'package:pesanmakan/screens/gates/kontrol_akses.dart';

class AppRoutes {
  static const String awal = '/';
  static const String login = '/login';
  static const String forgot = '/forgot';
  static const String emailSent = '/emailSent';
  static const String register = '/register';
  static const String gate = '/gate';

  static final Map<String, WidgetBuilder> routes = {
    awal: (context) => const TampilanAwal(),
    login: (context) => const Masuk(),
    forgot: (context) => const LupaKataSandi(),
    emailSent: (context) => const LupaKataSandi2(),
    register: (context) => const BuatAkun(),
    gate: (context) => const KontrolAkses(),
  };
}