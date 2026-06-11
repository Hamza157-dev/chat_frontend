// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoginEvent value)?  login,TResult Function( RegisterEvent value)?  register,TResult Function( VerifyEmailEvent value)?  verifyEmail,TResult Function( ResendOtpEvent value)?  resendOtp,TResult Function( ForgotPasswordEvent value)?  forgotPassword,TResult Function( ResetPasswordEvent value)?  resetPassword,TResult Function( LogoutEvent value)?  logout,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoginEvent() when login != null:
return login(_that);case RegisterEvent() when register != null:
return register(_that);case VerifyEmailEvent() when verifyEmail != null:
return verifyEmail(_that);case ResendOtpEvent() when resendOtp != null:
return resendOtp(_that);case ForgotPasswordEvent() when forgotPassword != null:
return forgotPassword(_that);case ResetPasswordEvent() when resetPassword != null:
return resetPassword(_that);case LogoutEvent() when logout != null:
return logout(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoginEvent value)  login,required TResult Function( RegisterEvent value)  register,required TResult Function( VerifyEmailEvent value)  verifyEmail,required TResult Function( ResendOtpEvent value)  resendOtp,required TResult Function( ForgotPasswordEvent value)  forgotPassword,required TResult Function( ResetPasswordEvent value)  resetPassword,required TResult Function( LogoutEvent value)  logout,}){
final _that = this;
switch (_that) {
case LoginEvent():
return login(_that);case RegisterEvent():
return register(_that);case VerifyEmailEvent():
return verifyEmail(_that);case ResendOtpEvent():
return resendOtp(_that);case ForgotPasswordEvent():
return forgotPassword(_that);case ResetPasswordEvent():
return resetPassword(_that);case LogoutEvent():
return logout(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoginEvent value)?  login,TResult? Function( RegisterEvent value)?  register,TResult? Function( VerifyEmailEvent value)?  verifyEmail,TResult? Function( ResendOtpEvent value)?  resendOtp,TResult? Function( ForgotPasswordEvent value)?  forgotPassword,TResult? Function( ResetPasswordEvent value)?  resetPassword,TResult? Function( LogoutEvent value)?  logout,}){
final _that = this;
switch (_that) {
case LoginEvent() when login != null:
return login(_that);case RegisterEvent() when register != null:
return register(_that);case VerifyEmailEvent() when verifyEmail != null:
return verifyEmail(_that);case ResendOtpEvent() when resendOtp != null:
return resendOtp(_that);case ForgotPasswordEvent() when forgotPassword != null:
return forgotPassword(_that);case ResetPasswordEvent() when resetPassword != null:
return resetPassword(_that);case LogoutEvent() when logout != null:
return logout(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String email,  String password)?  login,TResult Function( String email,  String password,  String username,  String phone)?  register,TResult Function( String email,  String code)?  verifyEmail,TResult Function( String email)?  resendOtp,TResult Function( String email)?  forgotPassword,TResult Function( String email,  String code,  String password)?  resetPassword,TResult Function()?  logout,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoginEvent() when login != null:
return login(_that.email,_that.password);case RegisterEvent() when register != null:
return register(_that.email,_that.password,_that.username,_that.phone);case VerifyEmailEvent() when verifyEmail != null:
return verifyEmail(_that.email,_that.code);case ResendOtpEvent() when resendOtp != null:
return resendOtp(_that.email);case ForgotPasswordEvent() when forgotPassword != null:
return forgotPassword(_that.email);case ResetPasswordEvent() when resetPassword != null:
return resetPassword(_that.email,_that.code,_that.password);case LogoutEvent() when logout != null:
return logout();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String email,  String password)  login,required TResult Function( String email,  String password,  String username,  String phone)  register,required TResult Function( String email,  String code)  verifyEmail,required TResult Function( String email)  resendOtp,required TResult Function( String email)  forgotPassword,required TResult Function( String email,  String code,  String password)  resetPassword,required TResult Function()  logout,}) {final _that = this;
switch (_that) {
case LoginEvent():
return login(_that.email,_that.password);case RegisterEvent():
return register(_that.email,_that.password,_that.username,_that.phone);case VerifyEmailEvent():
return verifyEmail(_that.email,_that.code);case ResendOtpEvent():
return resendOtp(_that.email);case ForgotPasswordEvent():
return forgotPassword(_that.email);case ResetPasswordEvent():
return resetPassword(_that.email,_that.code,_that.password);case LogoutEvent():
return logout();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String email,  String password)?  login,TResult? Function( String email,  String password,  String username,  String phone)?  register,TResult? Function( String email,  String code)?  verifyEmail,TResult? Function( String email)?  resendOtp,TResult? Function( String email)?  forgotPassword,TResult? Function( String email,  String code,  String password)?  resetPassword,TResult? Function()?  logout,}) {final _that = this;
switch (_that) {
case LoginEvent() when login != null:
return login(_that.email,_that.password);case RegisterEvent() when register != null:
return register(_that.email,_that.password,_that.username,_that.phone);case VerifyEmailEvent() when verifyEmail != null:
return verifyEmail(_that.email,_that.code);case ResendOtpEvent() when resendOtp != null:
return resendOtp(_that.email);case ForgotPasswordEvent() when forgotPassword != null:
return forgotPassword(_that.email);case ResetPasswordEvent() when resetPassword != null:
return resetPassword(_that.email,_that.code,_that.password);case LogoutEvent() when logout != null:
return logout();case _:
  return null;

}
}

}

/// @nodoc


class LoginEvent implements AuthEvent {
  const LoginEvent({required this.email, required this.password});
  

 final  String email;
 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginEventCopyWith<LoginEvent> get copyWith => _$LoginEventCopyWithImpl<LoginEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEvent&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,email,password);

@override
String toString() {
  return 'AuthEvent.login(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $LoginEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $LoginEventCopyWith(LoginEvent value, $Res Function(LoginEvent) _then) = _$LoginEventCopyWithImpl;
@useResult
$Res call({
 String email, String password
});




}
/// @nodoc
class _$LoginEventCopyWithImpl<$Res>
    implements $LoginEventCopyWith<$Res> {
  _$LoginEventCopyWithImpl(this._self, this._then);

  final LoginEvent _self;
  final $Res Function(LoginEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,}) {
  return _then(LoginEvent(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RegisterEvent implements AuthEvent {
  const RegisterEvent({required this.email, required this.password, required this.username, required this.phone});
  

 final  String email;
 final  String password;
 final  String username;
 final  String phone;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterEventCopyWith<RegisterEvent> get copyWith => _$RegisterEventCopyWithImpl<RegisterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterEvent&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.username, username) || other.username == username)&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode => Object.hash(runtimeType,email,password,username,phone);

@override
String toString() {
  return 'AuthEvent.register(email: $email, password: $password, username: $username, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $RegisterEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $RegisterEventCopyWith(RegisterEvent value, $Res Function(RegisterEvent) _then) = _$RegisterEventCopyWithImpl;
@useResult
$Res call({
 String email, String password, String username, String phone
});




}
/// @nodoc
class _$RegisterEventCopyWithImpl<$Res>
    implements $RegisterEventCopyWith<$Res> {
  _$RegisterEventCopyWithImpl(this._self, this._then);

  final RegisterEvent _self;
  final $Res Function(RegisterEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,Object? username = null,Object? phone = null,}) {
  return _then(RegisterEvent(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class VerifyEmailEvent implements AuthEvent {
  const VerifyEmailEvent({required this.email, required this.code});
  

 final  String email;
 final  String code;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifyEmailEventCopyWith<VerifyEmailEvent> get copyWith => _$VerifyEmailEventCopyWithImpl<VerifyEmailEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifyEmailEvent&&(identical(other.email, email) || other.email == email)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode => Object.hash(runtimeType,email,code);

@override
String toString() {
  return 'AuthEvent.verifyEmail(email: $email, code: $code)';
}


}

/// @nodoc
abstract mixin class $VerifyEmailEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $VerifyEmailEventCopyWith(VerifyEmailEvent value, $Res Function(VerifyEmailEvent) _then) = _$VerifyEmailEventCopyWithImpl;
@useResult
$Res call({
 String email, String code
});




}
/// @nodoc
class _$VerifyEmailEventCopyWithImpl<$Res>
    implements $VerifyEmailEventCopyWith<$Res> {
  _$VerifyEmailEventCopyWithImpl(this._self, this._then);

  final VerifyEmailEvent _self;
  final $Res Function(VerifyEmailEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? code = null,}) {
  return _then(VerifyEmailEvent(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ResendOtpEvent implements AuthEvent {
  const ResendOtpEvent({required this.email});
  

 final  String email;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResendOtpEventCopyWith<ResendOtpEvent> get copyWith => _$ResendOtpEventCopyWithImpl<ResendOtpEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResendOtpEvent&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'AuthEvent.resendOtp(email: $email)';
}


}

/// @nodoc
abstract mixin class $ResendOtpEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $ResendOtpEventCopyWith(ResendOtpEvent value, $Res Function(ResendOtpEvent) _then) = _$ResendOtpEventCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class _$ResendOtpEventCopyWithImpl<$Res>
    implements $ResendOtpEventCopyWith<$Res> {
  _$ResendOtpEventCopyWithImpl(this._self, this._then);

  final ResendOtpEvent _self;
  final $Res Function(ResendOtpEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(ResendOtpEvent(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ForgotPasswordEvent implements AuthEvent {
  const ForgotPasswordEvent({required this.email});
  

 final  String email;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForgotPasswordEventCopyWith<ForgotPasswordEvent> get copyWith => _$ForgotPasswordEventCopyWithImpl<ForgotPasswordEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPasswordEvent&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'AuthEvent.forgotPassword(email: $email)';
}


}

/// @nodoc
abstract mixin class $ForgotPasswordEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $ForgotPasswordEventCopyWith(ForgotPasswordEvent value, $Res Function(ForgotPasswordEvent) _then) = _$ForgotPasswordEventCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class _$ForgotPasswordEventCopyWithImpl<$Res>
    implements $ForgotPasswordEventCopyWith<$Res> {
  _$ForgotPasswordEventCopyWithImpl(this._self, this._then);

  final ForgotPasswordEvent _self;
  final $Res Function(ForgotPasswordEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(ForgotPasswordEvent(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ResetPasswordEvent implements AuthEvent {
  const ResetPasswordEvent({required this.email, required this.code, required this.password});
  

 final  String email;
 final  String code;
 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetPasswordEventCopyWith<ResetPasswordEvent> get copyWith => _$ResetPasswordEventCopyWithImpl<ResetPasswordEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetPasswordEvent&&(identical(other.email, email) || other.email == email)&&(identical(other.code, code) || other.code == code)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,email,code,password);

@override
String toString() {
  return 'AuthEvent.resetPassword(email: $email, code: $code, password: $password)';
}


}

/// @nodoc
abstract mixin class $ResetPasswordEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $ResetPasswordEventCopyWith(ResetPasswordEvent value, $Res Function(ResetPasswordEvent) _then) = _$ResetPasswordEventCopyWithImpl;
@useResult
$Res call({
 String email, String code, String password
});




}
/// @nodoc
class _$ResetPasswordEventCopyWithImpl<$Res>
    implements $ResetPasswordEventCopyWith<$Res> {
  _$ResetPasswordEventCopyWithImpl(this._self, this._then);

  final ResetPasswordEvent _self;
  final $Res Function(ResetPasswordEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? code = null,Object? password = null,}) {
  return _then(ResetPasswordEvent(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LogoutEvent implements AuthEvent {
  const LogoutEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogoutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.logout()';
}


}




// dart format on
