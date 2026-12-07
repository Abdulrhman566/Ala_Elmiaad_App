import 'entities/vehicle_entity.dart';

/// اقتراحات ماركات وموديلات شائعة (القائمة مجرد اقتراح، والمستخدم يكتب أي ماركة).
abstract final class VehicleCatalog {
  static const Map<String, List<String>> carModels = {
    'Toyota': ['Corolla', 'Yaris', 'Camry', 'Rav4', 'Fortuner'],
    'Hyundai': ['Elantra', 'Accent', 'Tucson', 'Creta', 'i10' , 'verna'],
    'Kia': ['Sportage', 'Cerato', 'Picanto', 'Sorento'],
    'Nissan': ['Sunny', 'Sentra', 'Qashqai', 'Juke'],
    'Chevrolet': ['Optra', 'Cruze', 'Lanos', 'Captiva'],
    'Suzuki': ['Swift', 'Dzire', 'Vitara', 'Ertiga'],
    'Skoda': ['Octavia', 'Fabia', 'Kodiaq'],
    'Fiat': ['Tipo', '128', 'Punto'],
    'Mitsubishi': ['Lancer', 'Attrage', 'Outlander'],
    'Renault': ['Logan', 'Duster', 'Megane'],
    'Peugeot': ['301', '508', '3008'],
    'MG': ['MG5', 'ZS', 'HS'],
    'BMW': ['320i', 'X1', 'X5'],
    'Mercedes-Benz': ['C180', 'E200', 'GLC'],
    'Honda': ['Civic', 'City', 'CR-V'],
  };

  static const Map<String, List<String>> motorcycleModels = {
    'Honda': ['CG 125', 'CBR 150', 'Wave'],
    'Yamaha': ['YBR 125', 'R15', 'FZ'],
    'Suzuki': ['GS 150', 'Gixxer'],
    'Bajaj': ['Pulsar 150', 'Boxer', 'Platina'],
    'TVS': ['Apache', 'Jupiter'],
    'Vespa': ['Primavera', 'GTS'],
    'KTM': ['Duke 200', 'Duke 390'],
    'Kawasaki': ['Ninja 400', 'Z650'],
    'SYM': ['Symphony', 'Jet'],
    'Benelli': ['TNT 300', '302S'],
  };

  static Map<String, List<String>> forType(VehicleType type) =>
      type == VehicleType.car ? carModels : motorcycleModels;
}
