// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DoctorNotifier)
final doctorProvider = DoctorNotifierProvider._();

final class DoctorNotifierProvider
    extends $AsyncNotifierProvider<DoctorNotifier, List<DoctorModel>> {
  DoctorNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'doctorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$doctorNotifierHash();

  @$internal
  @override
  DoctorNotifier create() => DoctorNotifier();
}

String _$doctorNotifierHash() => r'a99a378b22ae1fc490b3cb8b612a556d3c34421a';

abstract class _$DoctorNotifier extends $AsyncNotifier<List<DoctorModel>> {
  FutureOr<List<DoctorModel>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<DoctorModel>>, List<DoctorModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<DoctorModel>>, List<DoctorModel>>,
              AsyncValue<List<DoctorModel>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
