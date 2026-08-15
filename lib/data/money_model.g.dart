// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'money_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MoneyModelImpl _$$MoneyModelImplFromJson(Map<String, dynamic> json) =>
    _$MoneyModelImpl(
      code: json['Ccy'] as String,
      name: json['CcyNm_UZ'] as String,
      rate: json['Rate'] as String,
      date: json['Date'] as String,
    );

Map<String, dynamic> _$$MoneyModelImplToJson(_$MoneyModelImpl instance) =>
    <String, dynamic>{
      'Ccy': instance.code,
      'CcyNm_UZ': instance.name,
      'Rate': instance.rate,
      'Date': instance.date,
    };
