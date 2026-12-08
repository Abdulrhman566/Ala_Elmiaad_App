import '../entities/service_center_entity.dart';

abstract interface class ServiceCenterRepository {
  /// المراكز المخزّنة على الجهاز (بتشتغل أوفلاين).
  Stream<List<ServiceCenterEntity>> watch();

  /// بيسحب أحدث قايمة من Firestore. true لو في اتصال.
  Future<bool> refresh();
}
