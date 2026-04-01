import 'package:the_project/features/home/domain/models/entities/doctor_model.dart';

abstract class DoctorRepository {
  Future<List<DoctorModel>> getDoctors();
}
