import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // Ubah sesuai dengan device yang dipakai:
  // - Android emulator: http://10.0.2.2:3000
  // - iOS simulator: http://127.0.0.1:3000
  // - HP fisik: http://192.168.x.x:3000 (IP laptop)
  static const String _baseUrl = 'http://localhost:3000/api/auth';

  /// 🔹 REGISTER
  static Future<Map<String, dynamic>> register({
    required String username,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final res = await http.post(
        Uri.parse('$_baseUrl/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'email': email,
          'phone': phone,
          'password': password,
        }),
      );

      final data = jsonDecode(res.body);
      if (res.statusCode == 201 || res.statusCode == 200) {
        return {
          'success': true,
          'message': data['message'] ?? 'Registrasi berhasil!',
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Gagal registrasi',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Terjadi kesalahan: $e'};
    }
  }

  /// 🔹 LOGIN
  static Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    try {
      final res = await http.post(
        Uri.parse('$_baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );

      final data = jsonDecode(res.body.isNotEmpty ? res.body : '{}');
      final success = res.statusCode == 200 && data['token'] != null;

      if (success) {
        // 🔹 Simpan token & data user di SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', data['token']);
        await prefs.setString('username', data['user']['username'] ?? '');
        await prefs.setString(
          'userId',
          data['user']['user_id']?.toString() ?? '0',
        );
      }

      return {
        'success': res.statusCode == 200,
        'message': data['message'] ?? 'Login gagal',
        'token': data['token'],
        'user': data['user'],
      };
    } catch (e) {
      return {'success': false, 'message': 'Terjadi kesalahan: $e'};
    }
  }

  /// 🔹 KIRIM OTP
  static Future<Map<String, dynamic>> sendOtp(String email) async {
    try {
      final res = await http.post(
        Uri.parse('$_baseUrl/send-otp'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return {'success': true, 'message': data['message'] ?? 'OTP dikirim'};
      } else {
        final data = jsonDecode(res.body);
        return {
          'success': false,
          'message': data['message'] ?? 'Gagal kirim OTP',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Terjadi kesalahan: $e'};
    }
  }

  /// 🔹 VERIFIKASI OTP
  static Future<Map<String, dynamic>> verifyOtp(
    String email,
    String otp,
  ) async {
    try {
      final res = await http.post(
        Uri.parse('$_baseUrl/verify-otp'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'kode_otp': otp}),
      );

      final data = jsonDecode(res.body);
      if (res.statusCode == 200) {
        return {'success': true, 'message': data['message'] ?? 'OTP benar'};
      } else {
        return {'success': false, 'message': data['message'] ?? 'OTP salah'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Terjadi kesalahan: $e'};
    }
  }

  /// 🔹 RESET PASSWORD
  static Future<Map<String, dynamic>> resetPassword(
    String email,
    String newPassword,
  ) async {
    try {
      final res = await http.post(
        Uri.parse('$_baseUrl/reset-password'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'new_password': newPassword}),
      );

      final data = jsonDecode(res.body);
      if (res.statusCode == 200) {
        return {
          'success': true,
          'message': data['message'] ?? 'Password berhasil direset',
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Gagal reset password',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Terjadi kesalahan: $e'};
    }
  }
}
