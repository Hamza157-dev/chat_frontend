// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConversationState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConversationState()';
}


}

/// @nodoc
class $ConversationStateCopyWith<$Res>  {
$ConversationStateCopyWith(ConversationState _, $Res Function(ConversationState) __);
}


/// Adds pattern-matching-related methods to [ConversationState].
extension ConversationStatePatterns on ConversationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ConversationInitial value)?  initial,TResult Function( ConversationLoading value)?  loading,TResult Function( ConversationLoaded value)?  loaded,TResult Function( ConversationError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ConversationInitial() when initial != null:
return initial(_that);case ConversationLoading() when loading != null:
return loading(_that);case ConversationLoaded() when loaded != null:
return loaded(_that);case ConversationError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ConversationInitial value)  initial,required TResult Function( ConversationLoading value)  loading,required TResult Function( ConversationLoaded value)  loaded,required TResult Function( ConversationError value)  error,}){
final _that = this;
switch (_that) {
case ConversationInitial():
return initial(_that);case ConversationLoading():
return loading(_that);case ConversationLoaded():
return loaded(_that);case ConversationError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ConversationInitial value)?  initial,TResult? Function( ConversationLoading value)?  loading,TResult? Function( ConversationLoaded value)?  loaded,TResult? Function( ConversationError value)?  error,}){
final _that = this;
switch (_that) {
case ConversationInitial() when initial != null:
return initial(_that);case ConversationLoading() when loading != null:
return loading(_that);case ConversationLoaded() when loaded != null:
return loaded(_that);case ConversationError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<MessageEntity> messages,  String chatId,  String currentUserId,  bool isLoadingMore,  bool hasMore,  bool isOffline,  bool isOtherOnline,  DateTime? otherLastSeen)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ConversationInitial() when initial != null:
return initial();case ConversationLoading() when loading != null:
return loading();case ConversationLoaded() when loaded != null:
return loaded(_that.messages,_that.chatId,_that.currentUserId,_that.isLoadingMore,_that.hasMore,_that.isOffline,_that.isOtherOnline,_that.otherLastSeen);case ConversationError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<MessageEntity> messages,  String chatId,  String currentUserId,  bool isLoadingMore,  bool hasMore,  bool isOffline,  bool isOtherOnline,  DateTime? otherLastSeen)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case ConversationInitial():
return initial();case ConversationLoading():
return loading();case ConversationLoaded():
return loaded(_that.messages,_that.chatId,_that.currentUserId,_that.isLoadingMore,_that.hasMore,_that.isOffline,_that.isOtherOnline,_that.otherLastSeen);case ConversationError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<MessageEntity> messages,  String chatId,  String currentUserId,  bool isLoadingMore,  bool hasMore,  bool isOffline,  bool isOtherOnline,  DateTime? otherLastSeen)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case ConversationInitial() when initial != null:
return initial();case ConversationLoading() when loading != null:
return loading();case ConversationLoaded() when loaded != null:
return loaded(_that.messages,_that.chatId,_that.currentUserId,_that.isLoadingMore,_that.hasMore,_that.isOffline,_that.isOtherOnline,_that.otherLastSeen);case ConversationError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ConversationInitial implements ConversationState {
  const ConversationInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConversationState.initial()';
}


}




/// @nodoc


class ConversationLoading implements ConversationState {
  const ConversationLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConversationState.loading()';
}


}




/// @nodoc


class ConversationLoaded implements ConversationState {
  const ConversationLoaded({required final  List<MessageEntity> messages, required this.chatId, required this.currentUserId, this.isLoadingMore = false, this.hasMore = true, this.isOffline = false, this.isOtherOnline = false, this.otherLastSeen}): _messages = messages;
  

 final  List<MessageEntity> _messages;
 List<MessageEntity> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

 final  String chatId;
 final  String currentUserId;
@JsonKey() final  bool isLoadingMore;
@JsonKey() final  bool hasMore;
@JsonKey() final  bool isOffline;
/// Presence of the other user (non-group chats only).
@JsonKey() final  bool isOtherOnline;
 final  DateTime? otherLastSeen;

/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationLoadedCopyWith<ConversationLoaded> get copyWith => _$ConversationLoadedCopyWithImpl<ConversationLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationLoaded&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.chatId, chatId) || other.chatId == chatId)&&(identical(other.currentUserId, currentUserId) || other.currentUserId == currentUserId)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline)&&(identical(other.isOtherOnline, isOtherOnline) || other.isOtherOnline == isOtherOnline)&&(identical(other.otherLastSeen, otherLastSeen) || other.otherLastSeen == otherLastSeen));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages),chatId,currentUserId,isLoadingMore,hasMore,isOffline,isOtherOnline,otherLastSeen);

@override
String toString() {
  return 'ConversationState.loaded(messages: $messages, chatId: $chatId, currentUserId: $currentUserId, isLoadingMore: $isLoadingMore, hasMore: $hasMore, isOffline: $isOffline, isOtherOnline: $isOtherOnline, otherLastSeen: $otherLastSeen)';
}


}

/// @nodoc
abstract mixin class $ConversationLoadedCopyWith<$Res> implements $ConversationStateCopyWith<$Res> {
  factory $ConversationLoadedCopyWith(ConversationLoaded value, $Res Function(ConversationLoaded) _then) = _$ConversationLoadedCopyWithImpl;
@useResult
$Res call({
 List<MessageEntity> messages, String chatId, String currentUserId, bool isLoadingMore, bool hasMore, bool isOffline, bool isOtherOnline, DateTime? otherLastSeen
});




}
/// @nodoc
class _$ConversationLoadedCopyWithImpl<$Res>
    implements $ConversationLoadedCopyWith<$Res> {
  _$ConversationLoadedCopyWithImpl(this._self, this._then);

  final ConversationLoaded _self;
  final $Res Function(ConversationLoaded) _then;

/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? chatId = null,Object? currentUserId = null,Object? isLoadingMore = null,Object? hasMore = null,Object? isOffline = null,Object? isOtherOnline = null,Object? otherLastSeen = freezed,}) {
  return _then(ConversationLoaded(
messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<MessageEntity>,chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,currentUserId: null == currentUserId ? _self.currentUserId : currentUserId // ignore: cast_nullable_to_non_nullable
as String,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,isOtherOnline: null == isOtherOnline ? _self.isOtherOnline : isOtherOnline // ignore: cast_nullable_to_non_nullable
as bool,otherLastSeen: freezed == otherLastSeen ? _self.otherLastSeen : otherLastSeen // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class ConversationError implements ConversationState {
  const ConversationError({required this.message});
  

 final  String message;

/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationErrorCopyWith<ConversationError> get copyWith => _$ConversationErrorCopyWithImpl<ConversationError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ConversationState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ConversationErrorCopyWith<$Res> implements $ConversationStateCopyWith<$Res> {
  factory $ConversationErrorCopyWith(ConversationError value, $Res Function(ConversationError) _then) = _$ConversationErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ConversationErrorCopyWithImpl<$Res>
    implements $ConversationErrorCopyWith<$Res> {
  _$ConversationErrorCopyWithImpl(this._self, this._then);

  final ConversationError _self;
  final $Res Function(ConversationError) _then;

/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ConversationError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
