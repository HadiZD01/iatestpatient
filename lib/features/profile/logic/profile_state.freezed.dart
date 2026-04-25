// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState<$T>()';
}


}

/// @nodoc
class $ProfileStateCopyWith<T,$Res>  {
$ProfileStateCopyWith(ProfileState<T> _, $Res Function(ProfileState<T>) __);
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns<T> on ProfileState<T> {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial<T> value)?  initial,TResult Function( ProfileLoading<T> value)?  loading,TResult Function( ProfileSuccess<T> value)?  success,TResult Function( ProfileError<T> value)?  failure,TResult Function( ProfileUpdateLoading<T> value)?  updateLoading,TResult Function( ProfileUpdateSuccess<T> value)?  updateSuccess,TResult Function( ProfileUpdateError<T> value)?  updateError,TResult Function( LogOutSuccess<T> value)?  logOutSuccess,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case ProfileLoading() when loading != null:
return loading(_that);case ProfileSuccess() when success != null:
return success(_that);case ProfileError() when failure != null:
return failure(_that);case ProfileUpdateLoading() when updateLoading != null:
return updateLoading(_that);case ProfileUpdateSuccess() when updateSuccess != null:
return updateSuccess(_that);case ProfileUpdateError() when updateError != null:
return updateError(_that);case LogOutSuccess() when logOutSuccess != null:
return logOutSuccess(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial<T> value)  initial,required TResult Function( ProfileLoading<T> value)  loading,required TResult Function( ProfileSuccess<T> value)  success,required TResult Function( ProfileError<T> value)  failure,required TResult Function( ProfileUpdateLoading<T> value)  updateLoading,required TResult Function( ProfileUpdateSuccess<T> value)  updateSuccess,required TResult Function( ProfileUpdateError<T> value)  updateError,required TResult Function( LogOutSuccess<T> value)  logOutSuccess,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case ProfileLoading():
return loading(_that);case ProfileSuccess():
return success(_that);case ProfileError():
return failure(_that);case ProfileUpdateLoading():
return updateLoading(_that);case ProfileUpdateSuccess():
return updateSuccess(_that);case ProfileUpdateError():
return updateError(_that);case LogOutSuccess():
return logOutSuccess(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial<T> value)?  initial,TResult? Function( ProfileLoading<T> value)?  loading,TResult? Function( ProfileSuccess<T> value)?  success,TResult? Function( ProfileError<T> value)?  failure,TResult? Function( ProfileUpdateLoading<T> value)?  updateLoading,TResult? Function( ProfileUpdateSuccess<T> value)?  updateSuccess,TResult? Function( ProfileUpdateError<T> value)?  updateError,TResult? Function( LogOutSuccess<T> value)?  logOutSuccess,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case ProfileLoading() when loading != null:
return loading(_that);case ProfileSuccess() when success != null:
return success(_that);case ProfileError() when failure != null:
return failure(_that);case ProfileUpdateLoading() when updateLoading != null:
return updateLoading(_that);case ProfileUpdateSuccess() when updateSuccess != null:
return updateSuccess(_that);case ProfileUpdateError() when updateError != null:
return updateError(_that);case LogOutSuccess() when logOutSuccess != null:
return logOutSuccess(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( ProfileResponse profileResponse)?  success,TResult Function( ApiErrorModel apiErrorModel)?  failure,TResult Function()?  updateLoading,TResult Function( ProfileResponse profileResponse)?  updateSuccess,TResult Function( ApiErrorModel apiErrorModel)?  updateError,TResult Function()?  logOutSuccess,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case ProfileLoading() when loading != null:
return loading();case ProfileSuccess() when success != null:
return success(_that.profileResponse);case ProfileError() when failure != null:
return failure(_that.apiErrorModel);case ProfileUpdateLoading() when updateLoading != null:
return updateLoading();case ProfileUpdateSuccess() when updateSuccess != null:
return updateSuccess(_that.profileResponse);case ProfileUpdateError() when updateError != null:
return updateError(_that.apiErrorModel);case LogOutSuccess() when logOutSuccess != null:
return logOutSuccess();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( ProfileResponse profileResponse)  success,required TResult Function( ApiErrorModel apiErrorModel)  failure,required TResult Function()  updateLoading,required TResult Function( ProfileResponse profileResponse)  updateSuccess,required TResult Function( ApiErrorModel apiErrorModel)  updateError,required TResult Function()  logOutSuccess,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case ProfileLoading():
return loading();case ProfileSuccess():
return success(_that.profileResponse);case ProfileError():
return failure(_that.apiErrorModel);case ProfileUpdateLoading():
return updateLoading();case ProfileUpdateSuccess():
return updateSuccess(_that.profileResponse);case ProfileUpdateError():
return updateError(_that.apiErrorModel);case LogOutSuccess():
return logOutSuccess();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( ProfileResponse profileResponse)?  success,TResult? Function( ApiErrorModel apiErrorModel)?  failure,TResult? Function()?  updateLoading,TResult? Function( ProfileResponse profileResponse)?  updateSuccess,TResult? Function( ApiErrorModel apiErrorModel)?  updateError,TResult? Function()?  logOutSuccess,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case ProfileLoading() when loading != null:
return loading();case ProfileSuccess() when success != null:
return success(_that.profileResponse);case ProfileError() when failure != null:
return failure(_that.apiErrorModel);case ProfileUpdateLoading() when updateLoading != null:
return updateLoading();case ProfileUpdateSuccess() when updateSuccess != null:
return updateSuccess(_that.profileResponse);case ProfileUpdateError() when updateError != null:
return updateError(_that.apiErrorModel);case LogOutSuccess() when logOutSuccess != null:
return logOutSuccess();case _:
  return null;

}
}

}

/// @nodoc


class _Initial<T> implements ProfileState<T> {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState<$T>.initial()';
}


}




/// @nodoc


class ProfileLoading<T> implements ProfileState<T> {
  const ProfileLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState<$T>.loading()';
}


}




/// @nodoc


class ProfileSuccess<T> implements ProfileState<T> {
  const ProfileSuccess(this.profileResponse);
  

 final  ProfileResponse profileResponse;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileSuccessCopyWith<T, ProfileSuccess<T>> get copyWith => _$ProfileSuccessCopyWithImpl<T, ProfileSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileSuccess<T>&&(identical(other.profileResponse, profileResponse) || other.profileResponse == profileResponse));
}


@override
int get hashCode => Object.hash(runtimeType,profileResponse);

@override
String toString() {
  return 'ProfileState<$T>.success(profileResponse: $profileResponse)';
}


}

/// @nodoc
abstract mixin class $ProfileSuccessCopyWith<T,$Res> implements $ProfileStateCopyWith<T, $Res> {
  factory $ProfileSuccessCopyWith(ProfileSuccess<T> value, $Res Function(ProfileSuccess<T>) _then) = _$ProfileSuccessCopyWithImpl;
@useResult
$Res call({
 ProfileResponse profileResponse
});




}
/// @nodoc
class _$ProfileSuccessCopyWithImpl<T,$Res>
    implements $ProfileSuccessCopyWith<T, $Res> {
  _$ProfileSuccessCopyWithImpl(this._self, this._then);

  final ProfileSuccess<T> _self;
  final $Res Function(ProfileSuccess<T>) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profileResponse = null,}) {
  return _then(ProfileSuccess<T>(
null == profileResponse ? _self.profileResponse : profileResponse // ignore: cast_nullable_to_non_nullable
as ProfileResponse,
  ));
}


}

/// @nodoc


class ProfileError<T> implements ProfileState<T> {
  const ProfileError(this.apiErrorModel);
  

 final  ApiErrorModel apiErrorModel;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileErrorCopyWith<T, ProfileError<T>> get copyWith => _$ProfileErrorCopyWithImpl<T, ProfileError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileError<T>&&(identical(other.apiErrorModel, apiErrorModel) || other.apiErrorModel == apiErrorModel));
}


@override
int get hashCode => Object.hash(runtimeType,apiErrorModel);

@override
String toString() {
  return 'ProfileState<$T>.failure(apiErrorModel: $apiErrorModel)';
}


}

/// @nodoc
abstract mixin class $ProfileErrorCopyWith<T,$Res> implements $ProfileStateCopyWith<T, $Res> {
  factory $ProfileErrorCopyWith(ProfileError<T> value, $Res Function(ProfileError<T>) _then) = _$ProfileErrorCopyWithImpl;
@useResult
$Res call({
 ApiErrorModel apiErrorModel
});




}
/// @nodoc
class _$ProfileErrorCopyWithImpl<T,$Res>
    implements $ProfileErrorCopyWith<T, $Res> {
  _$ProfileErrorCopyWithImpl(this._self, this._then);

  final ProfileError<T> _self;
  final $Res Function(ProfileError<T>) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? apiErrorModel = null,}) {
  return _then(ProfileError<T>(
null == apiErrorModel ? _self.apiErrorModel : apiErrorModel // ignore: cast_nullable_to_non_nullable
as ApiErrorModel,
  ));
}


}

/// @nodoc


class ProfileUpdateLoading<T> implements ProfileState<T> {
  const ProfileUpdateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileUpdateLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState<$T>.updateLoading()';
}


}




/// @nodoc


class ProfileUpdateSuccess<T> implements ProfileState<T> {
  const ProfileUpdateSuccess(this.profileResponse);
  

 final  ProfileResponse profileResponse;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileUpdateSuccessCopyWith<T, ProfileUpdateSuccess<T>> get copyWith => _$ProfileUpdateSuccessCopyWithImpl<T, ProfileUpdateSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileUpdateSuccess<T>&&(identical(other.profileResponse, profileResponse) || other.profileResponse == profileResponse));
}


@override
int get hashCode => Object.hash(runtimeType,profileResponse);

@override
String toString() {
  return 'ProfileState<$T>.updateSuccess(profileResponse: $profileResponse)';
}


}

/// @nodoc
abstract mixin class $ProfileUpdateSuccessCopyWith<T,$Res> implements $ProfileStateCopyWith<T, $Res> {
  factory $ProfileUpdateSuccessCopyWith(ProfileUpdateSuccess<T> value, $Res Function(ProfileUpdateSuccess<T>) _then) = _$ProfileUpdateSuccessCopyWithImpl;
@useResult
$Res call({
 ProfileResponse profileResponse
});




}
/// @nodoc
class _$ProfileUpdateSuccessCopyWithImpl<T,$Res>
    implements $ProfileUpdateSuccessCopyWith<T, $Res> {
  _$ProfileUpdateSuccessCopyWithImpl(this._self, this._then);

  final ProfileUpdateSuccess<T> _self;
  final $Res Function(ProfileUpdateSuccess<T>) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profileResponse = null,}) {
  return _then(ProfileUpdateSuccess<T>(
null == profileResponse ? _self.profileResponse : profileResponse // ignore: cast_nullable_to_non_nullable
as ProfileResponse,
  ));
}


}

/// @nodoc


class ProfileUpdateError<T> implements ProfileState<T> {
  const ProfileUpdateError(this.apiErrorModel);
  

 final  ApiErrorModel apiErrorModel;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileUpdateErrorCopyWith<T, ProfileUpdateError<T>> get copyWith => _$ProfileUpdateErrorCopyWithImpl<T, ProfileUpdateError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileUpdateError<T>&&(identical(other.apiErrorModel, apiErrorModel) || other.apiErrorModel == apiErrorModel));
}


@override
int get hashCode => Object.hash(runtimeType,apiErrorModel);

@override
String toString() {
  return 'ProfileState<$T>.updateError(apiErrorModel: $apiErrorModel)';
}


}

/// @nodoc
abstract mixin class $ProfileUpdateErrorCopyWith<T,$Res> implements $ProfileStateCopyWith<T, $Res> {
  factory $ProfileUpdateErrorCopyWith(ProfileUpdateError<T> value, $Res Function(ProfileUpdateError<T>) _then) = _$ProfileUpdateErrorCopyWithImpl;
@useResult
$Res call({
 ApiErrorModel apiErrorModel
});




}
/// @nodoc
class _$ProfileUpdateErrorCopyWithImpl<T,$Res>
    implements $ProfileUpdateErrorCopyWith<T, $Res> {
  _$ProfileUpdateErrorCopyWithImpl(this._self, this._then);

  final ProfileUpdateError<T> _self;
  final $Res Function(ProfileUpdateError<T>) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? apiErrorModel = null,}) {
  return _then(ProfileUpdateError<T>(
null == apiErrorModel ? _self.apiErrorModel : apiErrorModel // ignore: cast_nullable_to_non_nullable
as ApiErrorModel,
  ));
}


}

/// @nodoc


class LogOutSuccess<T> implements ProfileState<T> {
  const LogOutSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogOutSuccess<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState<$T>.logOutSuccess()';
}


}




// dart format on
