import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:the_project/features/home/domain/models/entities/medical_model.dart';
import 'package:the_project/core/providers/doctors_provider.dart';

final hospitalsProvider = FutureProvider<List<MedicalModel>>((ref) async {
  final dio = ref.watch(dioProvider);

  try {
    final response = await dio.get(
      'https://doctor-booking-app-backend-6f8j.onrender.com/hospitals',
      options: Options(
        headers: {"Authorization": "Bearer 35726916281f4c829b66491abeb76cfb"},
      ),
    );

    if (response.statusCode == 200) {
      // إذا كانت البيانات تأتي مباشرة كقائمة (List)
      final List data = response.data;
      return data.map((item) => MedicalModel.fromMap(item)).toList();
    } else {
      throw Exception('No Data');
    }
  } on DioException catch (e) {
    throw Exception('No Intenet');
  }
});
