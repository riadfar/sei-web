import '../../utils/dio_methods.dart';
import '../../utils/end_points.dart';
import '../../utils/headers.dart';

class AdminApi{
  Future<Map<String, dynamic>> adminLogin({
    required Map<String, dynamic> data, //phone
  }) async {
    final response = await RemoteApi.post(
      EndPoints.adminLogin,
      headers: headers,
      body: data,
    );
    return response.data;
  }
}