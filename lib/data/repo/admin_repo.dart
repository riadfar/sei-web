import '../api/admin_api.dart';

class AdminRepo{
  final AdminApi adminApi;

  AdminRepo({required this.adminApi});

  Future<String> adminLogin({
    required String email,
    required String password,
  }) async {
    try {
      final response = await adminApi.adminLogin(
        data: {"email": email, "password": password},
      );
      final String status = response['status'];
      return status;
    } catch (e) {
      print('error in repo :${e.toString()}');
      rethrow;
    }
  }
}