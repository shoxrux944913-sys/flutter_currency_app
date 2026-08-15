// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'money_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MoneyModel _$MoneyModelFromJson(Map<String, dynamic> json) {
  return _MoneyModel.fromJson(json);
}

/// @nodoc
mixin _$MoneyModel {
  @JsonKey(name: 'Ccy')
  String get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'CcyNm_UZ')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'Rate')
  String get rate => throw _privateConstructorUsedError;
  @JsonKey(name: 'Date')
  String get date => throw _privateConstructorUsedError;

  /// Serializes this MoneyModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MoneyModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoneyModelCopyWith<MoneyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoneyModelCopyWith<$Res> {
  factory $MoneyModelCopyWith(
    MoneyModel value,
    $Res Function(MoneyModel) then,
  ) = _$MoneyModelCopyWithImpl<$Res, MoneyModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'Ccy') String code,
    @JsonKey(name: 'CcyNm_UZ') String name,
    @JsonKey(name: 'Rate') String rate,
    @JsonKey(name: 'Date') String date,
  });
}

/// @nodoc
class _$MoneyModelCopyWithImpl<$Res, $Val extends MoneyModel>
    implements $MoneyModelCopyWith<$Res> {
  _$MoneyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MoneyModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
    Object? rate = null,
    Object? date = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            rate: null == rate
                ? _value.rate
                : rate // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MoneyModelImplCopyWith<$Res>
    implements $MoneyModelCopyWith<$Res> {
  factory _$$MoneyModelImplCopyWith(
    _$MoneyModelImpl value,
    $Res Function(_$MoneyModelImpl) then,
  ) = __$$MoneyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'Ccy') String code,
    @JsonKey(name: 'CcyNm_UZ') String name,
    @JsonKey(name: 'Rate') String rate,
    @JsonKey(name: 'Date') String date,
  });
}

/// @nodoc
class __$$MoneyModelImplCopyWithImpl<$Res>
    extends _$MoneyModelCopyWithImpl<$Res, _$MoneyModelImpl>
    implements _$$MoneyModelImplCopyWith<$Res> {
  __$$MoneyModelImplCopyWithImpl(
    _$MoneyModelImpl _value,
    $Res Function(_$MoneyModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MoneyModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
    Object? rate = null,
    Object? date = null,
  }) {
    return _then(
      _$MoneyModelImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        rate: null == rate
            ? _value.rate
            : rate // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MoneyModelImpl implements _MoneyModel {
  const _$MoneyModelImpl({
    @JsonKey(name: 'Ccy') required this.code,
    @JsonKey(name: 'CcyNm_UZ') required this.name,
    @JsonKey(name: 'Rate') required this.rate,
    @JsonKey(name: 'Date') required this.date,
  });

  factory _$MoneyModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MoneyModelImplFromJson(json);

  @override
  @JsonKey(name: 'Ccy')
  final String code;
  @override
  @JsonKey(name: 'CcyNm_UZ')
  final String name;
  @override
  @JsonKey(name: 'Rate')
  final String rate;
  @override
  @JsonKey(name: 'Date')
  final String date;

  @override
  String toString() {
    return 'MoneyModel(code: $code, name: $name, rate: $rate, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoneyModelImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, name, rate, date);

  /// Create a copy of MoneyModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoneyModelImplCopyWith<_$MoneyModelImpl> get copyWith =>
      __$$MoneyModelImplCopyWithImpl<_$MoneyModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MoneyModelImplToJson(this);
  }
}

abstract class _MoneyModel implements MoneyModel {
  const factory _MoneyModel({
    @JsonKey(name: 'Ccy') required final String code,
    @JsonKey(name: 'CcyNm_UZ') required final String name,
    @JsonKey(name: 'Rate') required final String rate,
    @JsonKey(name: 'Date') required final String date,
  }) = _$MoneyModelImpl;

  factory _MoneyModel.fromJson(Map<String, dynamic> json) =
      _$MoneyModelImpl.fromJson;

  @override
  @JsonKey(name: 'Ccy')
  String get code;
  @override
  @JsonKey(name: 'CcyNm_UZ')
  String get name;
  @override
  @JsonKey(name: 'Rate')
  String get rate;
  @override
  @JsonKey(name: 'Date')
  String get date;

  /// Create a copy of MoneyModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoneyModelImplCopyWith<_$MoneyModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
