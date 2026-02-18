// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coffee_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoffeeModel _$CoffeeModelFromJson(Map<String, dynamic> json) => CoffeeModel(
  id: json['id'] as String,
  name: json['name'] as String,
  category: $enumDecode(_$CoffeeCategoryEnumMap, json['category']),
  image: json['image'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$CoffeeModelToJson(CoffeeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'description': instance.description,
      'category': _$CoffeeCategoryEnumMap[instance.category]!,
    };

const _$CoffeeCategoryEnumMap = {
  CoffeeCategory.hot: 'hot',
  CoffeeCategory.cold: 'cold',
  CoffeeCategory.jacobs: 'jacobs',
  CoffeeCategory.starbucks: 'starbucks',
};
