import 'package:equatable/equatable.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';

class ZakatMetalItemModel extends Equatable {
  const ZakatMetalItemModel({
    required this.id,
    required this.metal,
    required this.karat,
    required this.weightGrams,
    this.isPersonalJewelry = false,
  });

  final String id;
  final ZakatMetalType metal;
  final int karat;
  final double weightGrams;
  final bool isPersonalJewelry;

  double get pureGrams {
    if (weightGrams <= 0) return 0;
    if (metal == ZakatMetalType.gold) {
      return weightGrams * (karat / 24.0);
    }
    return weightGrams * (karat / 999.0);
  }

  factory ZakatMetalItemModel.fromJson(Map<String, dynamic> json) {
    return ZakatMetalItemModel(
      id: (json['id'] as String?) ?? '',
      metal: ZakatMetalType.values.firstWhere(
        (e) => e.name == json['metal'],
        orElse: () => ZakatMetalType.gold,
      ),
      karat: (json['karat'] as num?)?.toInt() ?? 24,
      weightGrams: (json['weight_grams'] as num?)?.toDouble() ?? 0.0,
      isPersonalJewelry: (json['is_personal_jewelry'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'metal': metal.name,
      'karat': karat,
      'weight_grams': weightGrams,
      'is_personal_jewelry': isPersonalJewelry,
    };
  }

  ZakatMetalItemModel copyWith({
    String? id,
    ZakatMetalType? metal,
    int? karat,
    double? weightGrams,
    bool? isPersonalJewelry,
  }) {
    return ZakatMetalItemModel(
      id: id ?? this.id,
      metal: metal ?? this.metal,
      karat: karat ?? this.karat,
      weightGrams: weightGrams ?? this.weightGrams,
      isPersonalJewelry: isPersonalJewelry ?? this.isPersonalJewelry,
    );
  }

  @override
  List<Object?> get props => [id, metal, karat, weightGrams, isPersonalJewelry];
}
