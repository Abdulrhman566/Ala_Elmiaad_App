import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/map_type_adapter.dart';
import '../../../../core/utils/firestore_parsing.dart';
import '../../domain/entities/service_center_entity.dart';

class ServiceCenterModel extends ServiceCenterEntity {
  const ServiceCenterModel({
    required super.id,
    required super.name,
    required super.address,
    required super.latitude,
    required super.longitude,
    super.phone,
    super.supportsCars,
    super.supportsMotorcycles,
    this.synced = true,
  });

  /// مراكز الخدمة بتيجي من Firestore (قراءة فقط)، فالـ default هنا true.
  final bool synced;

  factory ServiceCenterModel.fromMap(Map<String, dynamic> map) =>
      ServiceCenterModel(
        id: map['id'] as String,
        name: map['name'] as String? ?? '',
        address: map['address'] as String? ?? '',
        latitude: parseDouble(map['latitude']),
        longitude: parseDouble(map['longitude']),
        phone: map['phone'] as String?,
        supportsCars: map['supportsCars'] as bool? ?? true,
        supportsMotorcycles: map['supportsMotorcycles'] as bool? ?? false,
        synced: map['synced'] as bool? ?? true,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'address': address,
        'latitude': latitude,
        'longitude': longitude,
        'phone': phone,
        'supportsCars': supportsCars,
        'supportsMotorcycles': supportsMotorcycles,
        'synced': synced,
      };

  Map<String, dynamic> toFirestoreMap() => toMap()..remove('synced');

  @override
  List<Object?> get props => [...super.props, synced];
}

class ServiceCenterModelAdapter extends MapTypeAdapter<ServiceCenterModel> {
  @override
  int get typeId => HiveTypeIds.serviceCenter;

  @override
  Map<String, dynamic> toMap(ServiceCenterModel value) => value.toMap();

  @override
  ServiceCenterModel fromMap(Map<String, dynamic> map) =>
      ServiceCenterModel.fromMap(map);
}
