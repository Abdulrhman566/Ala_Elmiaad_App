import '../models/service_center_model.dart';

/// مراكز تجريبية بتظهر لحد ما تضيف مراكزك الحقيقية في Firestore
/// (collection اسمه service_centers). بتتمسح تلقائياً أول ما Firestore يرجّع بيانات.
const List<ServiceCenterModel> demoServiceCenters = [
  ServiceCenterModel(id: 'demo_1', name: 'مركز تجريبي · Demo Center 1', address: 'Nasr City, Cairo · مدينة نصر', latitude: 30.0561, longitude: 31.3301, supportsMotorcycles: true),
  ServiceCenterModel(id: 'demo_2', name: 'مركز تجريبي · Demo Center 2', address: 'Maadi, Cairo · المعادي', latitude: 29.9602, longitude: 31.2569),
  ServiceCenterModel(id: 'demo_3', name: 'مركز تجريبي · Demo Center 3', address: 'Dokki, Giza · الدقي', latitude: 30.0384, longitude: 31.2118, supportsMotorcycles: true),
  ServiceCenterModel(id: 'demo_4', name: 'مركز تجريبي · Demo Center 4', address: 'Heliopolis, Cairo · مصر الجديدة', latitude: 30.0911, longitude: 31.3225),
  ServiceCenterModel(id: 'demo_5', name: 'مركز تجريبي · Demo Center 5', address: '6th of October City · السادس من أكتوبر', latitude: 29.9285, longitude: 30.9188, supportsMotorcycles: true),
  ServiceCenterModel(id: 'demo_6', name: 'مركز تجريبي · Demo Center 6', address: 'Haram, Giza · الهرم', latitude: 29.9870, longitude: 31.1613),
  ServiceCenterModel(id: 'demo_7', name: 'مركز تجريبي · Demo Center 7', address: 'New Cairo · القاهرة الجديدة', latitude: 30.0074, longitude: 31.4913, supportsMotorcycles: true),
  ServiceCenterModel(id: 'demo_8', name: 'مركز تجريبي · Demo Center 8', address: 'Shubra, Cairo · شبرا', latitude: 30.1128, longitude: 31.2441),
];
