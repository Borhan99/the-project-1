import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:the_project/features/home/domain/models/entities/doctor_model.dart';
import 'package:the_project/core/providers/doctors_provider.dart';

part 'favorite_provider.g.dart';

@riverpod
class DoctorNotifier extends _$DoctorNotifier {
  @override
  FutureOr<List<DoctorModel>> build() async {
    // 1. نحن نراقب الـ FutureProvider مباشرة
    // 2. بما أن build ترجع FutureOr، فهي ستنتظر انتهاء الـ doctorsProvider تلقائياً
    final List<DoctorModel> doctors = await ref.watch(doctorsProvider.future);

    return doctors;
  }
}
