import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController namaController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool _lihatSandi = false;
  bool _setuju = true;

  @override
  void dispose() {
    namaController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void daftar() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Pendaftaran berhasil')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: warnaGround,
        body: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Container(
                // Warna ungu di belakang sudut lengkung atas lembar putih.
                color: warnaPrimaryDeep,
                child: Container(
                  decoration: const BoxDecoration(
                    color: warnaSurface,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Text(
                                    'Daftar akun',
                                    style: TextStyle(
                                      color: warnaInk,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.36,
                                      height: 1.33,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  const Text(
                                    'Lengkapi data untuk membuat akun kasir.',
                                    style: TextStyle(
                                      color: warnaMuted,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      height: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  _buildLabel('Nama lengkap'),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: namaController,
                                    textCapitalization:
                                        TextCapitalization.words,
                                    style: const TextStyle(
                                      color: warnaInk,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    decoration: _dekorasiInput(
                                      hint: 'Rani Kusuma',
                                      ikon: Icons.person_outline,
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Nama wajib diisi';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 20),
                                  _buildLabel('Email'),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    style: const TextStyle(
                                      color: warnaInk,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    decoration: _dekorasiInput(
                                      hint: 'rani@warmocean.id',
                                      ikon: Icons.mail_outline,
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Email wajib diisi';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 14),
                                  _buildLabel('Kata sandi'),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: passwordController,
                                    obscureText: !_lihatSandi,
                                    style: const TextStyle(
                                      color: warnaInk,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    decoration: _dekorasiInput(
                                      hint: 'Minimal 6 karakter',
                                      ikon: Icons.lock_outline,
                                      aksi: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            _lihatSandi = !_lihatSandi;
                                          });
                                        },
                                        icon: Icon(
                                          _lihatSandi
                                              ? Icons.visibility_off_outlined
                                              : Icons.visibility_outlined,
                                        ),
                                        color: warnaIkonMuted,
                                        iconSize: 19,
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(
                                          minWidth: 44,
                                          minHeight: 48,
                                        ),
                                      ),
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Password wajib diisi';
                                      }
                                      if (value.length < 6) {
                                        return 'Password minimal 6 karakter';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 14),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _setuju = !_setuju;
                                      });
                                    },
                                    behavior: HitTestBehavior.opaque,
                                    child: Row(
                                      children: [
                                        _buildKotakCentang(_setuju),
                                        const SizedBox(width: 8),
                                        const Expanded(
                                          child: Text(
                                            'Saya setuju dengan ketentuan layanan',
                                            style: TextStyle(
                                              color: warnaMuted,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              height: 1.33,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  _buildTombolDaftar(),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
                          child: _buildFooter(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: warnaPrimaryDeep,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0x1FFFFFFF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.waves,
                      color: Color(0xFFFF9B70),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Warm Ocean',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.32,
                          height: 1.25,
                        ),
                      ),
                      Text(
                        'Point of Sale · Kemang',
                        style: TextStyle(
                          color: Color(0x8FFFFFFF),
                          fontSize: 10.5,
                          fontWeight: FontWeight.w500,
                          height: 1.33,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 28),
              const Text(
                'Buat akun baru.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.98,
                  height: 1.18,
                ),
              ),
              const SizedBox(height: 8),
              const SizedBox(
                width: 290,
                child: Text(
                  'Daftarkan akun untuk mulai mengelola shift dan pesanan.',
                  style: TextStyle(
                    color: Color(0xA8FFFFFF),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    height: 1.46,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String teks) {
    return Text(
      teks,
      style: const TextStyle(
        color: warnaInk,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 1.33,
      ),
    );
  }

  InputDecoration _dekorasiInput({
    required String hint,
    required IconData ikon,
    Widget? aksi,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: warnaFaint,
        fontSize: 13.5,
        fontWeight: FontWeight.w500,
      ),
      filled: true,
      fillColor: warnaGround,
      prefixIcon: Icon(ikon, color: warnaIkonMuted, size: 18),
      prefixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 48),
      suffixIcon: aksi,
      suffixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 48),
      contentPadding: const EdgeInsets.symmetric(vertical: 14),
      isDense: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: warnaAccent, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: warnaAccent, width: 1),
      ),
      errorStyle: const TextStyle(fontSize: 11, height: 1.3),
    );
  }

  Widget _buildKotakCentang(bool aktif) {
    return Container(
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        color: aktif ? warnaPrimary : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: aktif ? null : Border.all(color: warnaLine, width: 1.5),
      ),
      child: aktif
          ? const Icon(Icons.check, color: Colors.white, size: 11)
          : null,
    );
  }

  Widget _buildTombolDaftar() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x3D5A3FD6),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: SizedBox(
        height: 50,
        child: ElevatedButton(
          onPressed: daftar,
          style: ElevatedButton.styleFrom(
            backgroundColor: warnaPrimary,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Buat akun',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, size: 17),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Text.rich(
            TextSpan(
              text: 'Sudah punya akun? ',
              style: const TextStyle(
                color: warnaMuted,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
              children: const [
                TextSpan(
                  text: 'Masuk',
                  style: TextStyle(
                    color: warnaPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Dengan mendaftar, Anda menyetujui ketentuan layanan Warm Ocean.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: warnaFaint,
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            height: 1.33,
          ),
        ),
      ],
    );
  }
}
