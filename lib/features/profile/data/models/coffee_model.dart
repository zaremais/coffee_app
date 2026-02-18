import 'package:coffee_app/core/enum/coffee_category.dart';
import 'package:coffee_app/features/profile/domain/entities/coffee_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'coffee_model.g.dart';

@JsonSerializable()
class CoffeeModel extends CoffeeEntity {
  CoffeeModel({
    required super.id,
    required super.name,
    required super.category,
    required super.image,
    required super.description,
  });

  factory CoffeeModel.fromJson(Map<String, dynamic> json) =>
      _$CoffeeModelFromJson(json);

  Map<String, dynamic> toJson() => _$CoffeeModelToJson(this);
}
