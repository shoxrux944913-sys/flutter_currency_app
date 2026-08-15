import 'package:freezed_annotation/freezed_annotation.dart'; 

part 'money_model.freezed.dart';
part 'money_model.g.dart';

@freezed
class  MoneyModel with _$MoneyModel {
  const factory MoneyModel({
    @JsonKey(name: 'Ccy') required String code,
    @JsonKey(name: 'CcyNm_UZ') required String name,
    @JsonKey(name: 'Rate') required String rate,
    @JsonKey(name: 'Date') required String date,
  }) = _MoneyModel;
  factory MoneyModel.fromJson(Map<String, dynamic> json) => _$MoneyModelFromJson(json);
}

