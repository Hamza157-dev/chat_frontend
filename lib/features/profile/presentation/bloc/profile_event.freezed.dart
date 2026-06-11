// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetProfileEvent value)?  getProfile,TResult Function( UpdateProfileEvent value)?  updateProfile,TResult Function( UploadAvatarEvent value)?  uploadAvatar,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetProfileEvent() when getProfile != null:
return getProfile(_that);case UpdateProfileEvent() when updateProfile != null:
return updateProfile(_that);case UploadAvatarEvent() when uploadAvatar != null:
return uploadAvatar(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetProfileEvent value)  getProfile,required TResult Function( UpdateProfileEvent value)  updateProfile,required TResult Function( UploadAvatarEvent value)  uploadAvatar,}){
final _that = this;
switch (_that) {
case GetProfileEvent():
return getProfile(_that);case UpdateProfileEvent():
return updateProfile(_that);case UploadAvatarEvent():
return uploadAvatar(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetProfileEvent value)?  getProfile,TResult? Function( UpdateProfileEvent value)?  updateProfile,TResult? Function( UploadAvatarEvent value)?  uploadAvatar,}){
final _that = this;
switch (_that) {
case GetProfileEvent() when getProfile != null:
return getProfile(_that);case UpdateProfileEvent() when updateProfile != null:
return updateProfile(_that);case UploadAvatarEvent() when uploadAvatar != null:
return uploadAvatar(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getProfile,TResult Function( UpdateProfileRequest request)?  updateProfile,TResult Function( String filePath)?  uploadAvatar,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetProfileEvent() when getProfile != null:
return getProfile();case UpdateProfileEvent() when updateProfile != null:
return updateProfile(_that.request);case UploadAvatarEvent() when uploadAvatar != null:
return uploadAvatar(_that.filePath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getProfile,required TResult Function( UpdateProfileRequest request)  updateProfile,required TResult Function( String filePath)  uploadAvatar,}) {final _that = this;
switch (_that) {
case GetProfileEvent():
return getProfile();case UpdateProfileEvent():
return updateProfile(_that.request);case UploadAvatarEvent():
return uploadAvatar(_that.filePath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getProfile,TResult? Function( UpdateProfileRequest request)?  updateProfile,TResult? Function( String filePath)?  uploadAvatar,}) {final _that = this;
switch (_that) {
case GetProfileEvent() when getProfile != null:
return getProfile();case UpdateProfileEvent() when updateProfile != null:
return updateProfile(_that.request);case UploadAvatarEvent() when uploadAvatar != null:
return uploadAvatar(_that.filePath);case _:
  return null;

}
}

}

/// @nodoc


class GetProfileEvent implements ProfileEvent {
  const GetProfileEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.getProfile()';
}


}




/// @nodoc


class UpdateProfileEvent implements ProfileEvent {
  const UpdateProfileEvent({required this.request});
  

 final  UpdateProfileRequest request;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProfileEventCopyWith<UpdateProfileEvent> get copyWith => _$UpdateProfileEventCopyWithImpl<UpdateProfileEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProfileEvent&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,request);

@override
String toString() {
  return 'ProfileEvent.updateProfile(request: $request)';
}


}

/// @nodoc
abstract mixin class $UpdateProfileEventCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory $UpdateProfileEventCopyWith(UpdateProfileEvent value, $Res Function(UpdateProfileEvent) _then) = _$UpdateProfileEventCopyWithImpl;
@useResult
$Res call({
 UpdateProfileRequest request
});




}
/// @nodoc
class _$UpdateProfileEventCopyWithImpl<$Res>
    implements $UpdateProfileEventCopyWith<$Res> {
  _$UpdateProfileEventCopyWithImpl(this._self, this._then);

  final UpdateProfileEvent _self;
  final $Res Function(UpdateProfileEvent) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(UpdateProfileEvent(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as UpdateProfileRequest,
  ));
}


}

/// @nodoc


class UploadAvatarEvent implements ProfileEvent {
  const UploadAvatarEvent({required this.filePath});
  

 final  String filePath;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadAvatarEventCopyWith<UploadAvatarEvent> get copyWith => _$UploadAvatarEventCopyWithImpl<UploadAvatarEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadAvatarEvent&&(identical(other.filePath, filePath) || other.filePath == filePath));
}


@override
int get hashCode => Object.hash(runtimeType,filePath);

@override
String toString() {
  return 'ProfileEvent.uploadAvatar(filePath: $filePath)';
}


}

/// @nodoc
abstract mixin class $UploadAvatarEventCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory $UploadAvatarEventCopyWith(UploadAvatarEvent value, $Res Function(UploadAvatarEvent) _then) = _$UploadAvatarEventCopyWithImpl;
@useResult
$Res call({
 String filePath
});




}
/// @nodoc
class _$UploadAvatarEventCopyWithImpl<$Res>
    implements $UploadAvatarEventCopyWith<$Res> {
  _$UploadAvatarEventCopyWithImpl(this._self, this._then);

  final UploadAvatarEvent _self;
  final $Res Function(UploadAvatarEvent) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filePath = null,}) {
  return _then(UploadAvatarEvent(
filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
