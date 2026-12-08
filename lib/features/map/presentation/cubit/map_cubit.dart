import 'dart:async';

import 'package:ala_elmiaad_app/core/utils/date_status.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';

import '../../../vehicles/domain/entities/vehicle_entity.dart';
import '../../domain/entities/service_center_entity.dart';
import '../../domain/repositories/service_center_repository.dart';

enum LocationAccess { unknown, granted, denied, deniedForever, serviceDisabled }

class MapState extends Equatable {
  const MapState({
    this.status = DataStatus.loading,
    this.centers = const [],
    this.access = LocationAccess.unknown,
    this.userLat,
    this.userLng,
    this.query = '',
    this.type,
    this.selectedId,
  });

  final DataStatus status;
  final List<ServiceCenterEntity> centers;
  final LocationAccess access;
  final double? userLat;
  final double? userLng;
  final String query;
  final VehicleType? type;
  final String? selectedId;

  bool get hasPosition => userLat != null && userLng != null;

  /// المسافة بالمتر لو موقع المستخدم معروف.
  double? distanceTo(ServiceCenterEntity c) => hasPosition
      ? Geolocator.distanceBetween(userLat!, userLng!, c.latitude, c.longitude)
      : null;

  /// المراكز بعد البحث والفلتر، والأقرب أولاً لو الموقع معروف.
  List<ServiceCenterEntity> get visible {
    final q = query.trim().toLowerCase();
    final list = centers.where((c) {
      if (type == VehicleType.car && !c.supportsCars) return false;
      if (type == VehicleType.motorcycle && !c.supportsMotorcycles) return false;
      if (q.isEmpty) return true;
      return c.name.toLowerCase().contains(q) || c.address.toLowerCase().contains(q);
    }).toList();
    if (hasPosition) {
      list.sort((a, b) => distanceTo(a)!.compareTo(distanceTo(b)!));
    }
    return list;
  }

  MapState copyWith({
    DataStatus? status,
    List<ServiceCenterEntity>? centers,
    LocationAccess? access,
    double? userLat,
    double? userLng,
    String? query,
    VehicleType? type,
    bool clearType = false,
    String? selectedId,
    bool clearSelected = false,
  }) =>
      MapState(
        status: status ?? this.status,
        centers: centers ?? this.centers,
        access: access ?? this.access,
        userLat: userLat ?? this.userLat,
        userLng: userLng ?? this.userLng,
        query: query ?? this.query,
        type: clearType ? null : (type ?? this.type),
        selectedId: clearSelected ? null : (selectedId ?? this.selectedId),
      );

  @override
  List<Object?> get props =>
      [status, centers, access, userLat, userLng, query, type, selectedId];
}

@injectable
class MapCubit extends Cubit<MapState> {
  MapCubit(this._repository) : super(const MapState()) {
    _subscription = _repository.watch().listen(
          (data) => emit(state.copyWith(status: DataStatus.ready, centers: data)),
          onError: (Object _) => emit(state.copyWith(status: DataStatus.failure)),
        );
    unawaited(_repository.refresh());
  }

  final ServiceCenterRepository _repository;
  StreamSubscription<List<ServiceCenterEntity>>? _subscription;

  void setQuery(String query) => emit(state.copyWith(query: query));

  void setType(VehicleType? type) => emit(
        type == null ? state.copyWith(clearType: true) : state.copyWith(type: type),
      );

  void select(String? id) => emit(
        id == null ? state.copyWith(clearSelected: true) : state.copyWith(selectedId: id),
      );

  Future<void> retryLoad() async {
    emit(state.copyWith(status: DataStatus.loading));
    await _repository.refresh();
    if (state.status == DataStatus.loading) {
      emit(state.copyWith(status: DataStatus.ready));
    }
  }

  /// بيطلب إذن الموقع ويجيب مكان المستخدم. لو مرفوض، الشاشة بتعرض البحث اليدوي.
  Future<void> requestLocation() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        emit(state.copyWith(access: LocationAccess.serviceDisabled));
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        emit(state.copyWith(access: LocationAccess.deniedForever));
        return;
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.unableToDetermine) {
        emit(state.copyWith(access: LocationAccess.denied));
        return;
      }
      emit(state.copyWith(access: LocationAccess.granted));
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 12),
        ),
      );
      emit(
        state.copyWith(userLat: position.latitude, userLng: position.longitude),
      );
    } catch (_) {
      // مفيش تحديد موقع دلوقتي: نكمل بدون ترتيب بالمسافة.
    }
  }

  Future<void> openAppSettings() => Geolocator.openAppSettings();

  Future<void> openLocationSettings() => Geolocator.openLocationSettings();

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
