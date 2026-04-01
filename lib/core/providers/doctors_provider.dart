import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:the_project/features/home/domain/models/entities/doctor_model.dart';

// يفضل تعريف نسخة واحدة من Dio واستخدامها في التطبيق
final dioProvider = Provider<Dio>((ref) => Dio());

final doctorsProvider = FutureProvider<List<DoctorModel>>((ref) async {
  final dio = ref.watch(dioProvider);

  try {
    final response = await dio.get(
      'https://doctor-booking-app-backend-6f8j.onrender.com/doctors',
      options: Options(
        headers: {
          "Authorization": "Bearer 35726916281f4c829b66491abeb76cfb",
          // "Bearer ${getIt.get<SharedPreferences>().getString('token')}",
        },
      ),
    );
    {}

    // Dio يقوم بعمل json.decode تلقائياً، لذا نصل لـ response.data مباشرة
    if (response.statusCode == 200) {
      final List data = response.data;
      return data.map((item) => DoctorModel.fromMap(item)).toList();
    } else {
      throw Exception('No Data');
    }
    // ignore: unused_catch_clause
  } on DioException catch (e) {
    // معالجة أخطاء Dio بشكل مخصص
    throw Exception('No Intenet');
  }
});
