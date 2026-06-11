// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState()';
}


}

/// @nodoc
class $ChatStateCopyWith<$Res>  {
$ChatStateCopyWith(ChatState _, $Res Function(ChatState) __);
}


/// Adds pattern-matching-related methods to [ChatState].
extension ChatStatePatterns on ChatState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChatInitial value)?  initial,TResult Function( ChatLoading value)?  loading,TResult Function( ChatsLoaded value)?  chatsLoaded,TResult Function( ChatLoaded value)?  chatLoaded,TResult Function( ChatCreated value)?  chatCreated,TResult Function( ChatUpdated value)?  chatUpdated,TResult Function( ChatDeleted value)?  chatDeleted,TResult Function( MemberAdded value)?  memberAdded,TResult Function( MemberRemoved value)?  memberRemoved,TResult Function( LeftChat value)?  leftChat,TResult Function( ChatError value)?  error,TResult Function( ChatSuccess value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChatInitial() when initial != null:
return initial(_that);case ChatLoading() when loading != null:
return loading(_that);case ChatsLoaded() when chatsLoaded != null:
return chatsLoaded(_that);case ChatLoaded() when chatLoaded != null:
return chatLoaded(_that);case ChatCreated() when chatCreated != null:
return chatCreated(_that);case ChatUpdated() when chatUpdated != null:
return chatUpdated(_that);case ChatDeleted() when chatDeleted != null:
return chatDeleted(_that);case MemberAdded() when memberAdded != null:
return memberAdded(_that);case MemberRemoved() when memberRemoved != null:
return memberRemoved(_that);case LeftChat() when leftChat != null:
return leftChat(_that);case ChatError() when error != null:
return error(_that);case ChatSuccess() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChatInitial value)  initial,required TResult Function( ChatLoading value)  loading,required TResult Function( ChatsLoaded value)  chatsLoaded,required TResult Function( ChatLoaded value)  chatLoaded,required TResult Function( ChatCreated value)  chatCreated,required TResult Function( ChatUpdated value)  chatUpdated,required TResult Function( ChatDeleted value)  chatDeleted,required TResult Function( MemberAdded value)  memberAdded,required TResult Function( MemberRemoved value)  memberRemoved,required TResult Function( LeftChat value)  leftChat,required TResult Function( ChatError value)  error,required TResult Function( ChatSuccess value)  success,}){
final _that = this;
switch (_that) {
case ChatInitial():
return initial(_that);case ChatLoading():
return loading(_that);case ChatsLoaded():
return chatsLoaded(_that);case ChatLoaded():
return chatLoaded(_that);case ChatCreated():
return chatCreated(_that);case ChatUpdated():
return chatUpdated(_that);case ChatDeleted():
return chatDeleted(_that);case MemberAdded():
return memberAdded(_that);case MemberRemoved():
return memberRemoved(_that);case LeftChat():
return leftChat(_that);case ChatError():
return error(_that);case ChatSuccess():
return success(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChatInitial value)?  initial,TResult? Function( ChatLoading value)?  loading,TResult? Function( ChatsLoaded value)?  chatsLoaded,TResult? Function( ChatLoaded value)?  chatLoaded,TResult? Function( ChatCreated value)?  chatCreated,TResult? Function( ChatUpdated value)?  chatUpdated,TResult? Function( ChatDeleted value)?  chatDeleted,TResult? Function( MemberAdded value)?  memberAdded,TResult? Function( MemberRemoved value)?  memberRemoved,TResult? Function( LeftChat value)?  leftChat,TResult? Function( ChatError value)?  error,TResult? Function( ChatSuccess value)?  success,}){
final _that = this;
switch (_that) {
case ChatInitial() when initial != null:
return initial(_that);case ChatLoading() when loading != null:
return loading(_that);case ChatsLoaded() when chatsLoaded != null:
return chatsLoaded(_that);case ChatLoaded() when chatLoaded != null:
return chatLoaded(_that);case ChatCreated() when chatCreated != null:
return chatCreated(_that);case ChatUpdated() when chatUpdated != null:
return chatUpdated(_that);case ChatDeleted() when chatDeleted != null:
return chatDeleted(_that);case MemberAdded() when memberAdded != null:
return memberAdded(_that);case MemberRemoved() when memberRemoved != null:
return memberRemoved(_that);case LeftChat() when leftChat != null:
return leftChat(_that);case ChatError() when error != null:
return error(_that);case ChatSuccess() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ChatEntity> chats,  bool isOffline)?  chatsLoaded,TResult Function( ChatEntity chat)?  chatLoaded,TResult Function( ChatEntity chat)?  chatCreated,TResult Function( ChatEntity chat)?  chatUpdated,TResult Function()?  chatDeleted,TResult Function( ChatEntity chat)?  memberAdded,TResult Function()?  memberRemoved,TResult Function()?  leftChat,TResult Function( String message)?  error,TResult Function( String? message)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChatInitial() when initial != null:
return initial();case ChatLoading() when loading != null:
return loading();case ChatsLoaded() when chatsLoaded != null:
return chatsLoaded(_that.chats,_that.isOffline);case ChatLoaded() when chatLoaded != null:
return chatLoaded(_that.chat);case ChatCreated() when chatCreated != null:
return chatCreated(_that.chat);case ChatUpdated() when chatUpdated != null:
return chatUpdated(_that.chat);case ChatDeleted() when chatDeleted != null:
return chatDeleted();case MemberAdded() when memberAdded != null:
return memberAdded(_that.chat);case MemberRemoved() when memberRemoved != null:
return memberRemoved();case LeftChat() when leftChat != null:
return leftChat();case ChatError() when error != null:
return error(_that.message);case ChatSuccess() when success != null:
return success(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ChatEntity> chats,  bool isOffline)  chatsLoaded,required TResult Function( ChatEntity chat)  chatLoaded,required TResult Function( ChatEntity chat)  chatCreated,required TResult Function( ChatEntity chat)  chatUpdated,required TResult Function()  chatDeleted,required TResult Function( ChatEntity chat)  memberAdded,required TResult Function()  memberRemoved,required TResult Function()  leftChat,required TResult Function( String message)  error,required TResult Function( String? message)  success,}) {final _that = this;
switch (_that) {
case ChatInitial():
return initial();case ChatLoading():
return loading();case ChatsLoaded():
return chatsLoaded(_that.chats,_that.isOffline);case ChatLoaded():
return chatLoaded(_that.chat);case ChatCreated():
return chatCreated(_that.chat);case ChatUpdated():
return chatUpdated(_that.chat);case ChatDeleted():
return chatDeleted();case MemberAdded():
return memberAdded(_that.chat);case MemberRemoved():
return memberRemoved();case LeftChat():
return leftChat();case ChatError():
return error(_that.message);case ChatSuccess():
return success(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ChatEntity> chats,  bool isOffline)?  chatsLoaded,TResult? Function( ChatEntity chat)?  chatLoaded,TResult? Function( ChatEntity chat)?  chatCreated,TResult? Function( ChatEntity chat)?  chatUpdated,TResult? Function()?  chatDeleted,TResult? Function( ChatEntity chat)?  memberAdded,TResult? Function()?  memberRemoved,TResult? Function()?  leftChat,TResult? Function( String message)?  error,TResult? Function( String? message)?  success,}) {final _that = this;
switch (_that) {
case ChatInitial() when initial != null:
return initial();case ChatLoading() when loading != null:
return loading();case ChatsLoaded() when chatsLoaded != null:
return chatsLoaded(_that.chats,_that.isOffline);case ChatLoaded() when chatLoaded != null:
return chatLoaded(_that.chat);case ChatCreated() when chatCreated != null:
return chatCreated(_that.chat);case ChatUpdated() when chatUpdated != null:
return chatUpdated(_that.chat);case ChatDeleted() when chatDeleted != null:
return chatDeleted();case MemberAdded() when memberAdded != null:
return memberAdded(_that.chat);case MemberRemoved() when memberRemoved != null:
return memberRemoved();case LeftChat() when leftChat != null:
return leftChat();case ChatError() when error != null:
return error(_that.message);case ChatSuccess() when success != null:
return success(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ChatInitial implements ChatState {
  const ChatInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.initial()';
}


}




/// @nodoc


class ChatLoading implements ChatState {
  const ChatLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.loading()';
}


}




/// @nodoc


class ChatsLoaded implements ChatState {
  const ChatsLoaded({required final  List<ChatEntity> chats, this.isOffline = false}): _chats = chats;
  

 final  List<ChatEntity> _chats;
 List<ChatEntity> get chats {
  if (_chats is EqualUnmodifiableListView) return _chats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chats);
}

@JsonKey() final  bool isOffline;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatsLoadedCopyWith<ChatsLoaded> get copyWith => _$ChatsLoadedCopyWithImpl<ChatsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatsLoaded&&const DeepCollectionEquality().equals(other._chats, _chats)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_chats),isOffline);

@override
String toString() {
  return 'ChatState.chatsLoaded(chats: $chats, isOffline: $isOffline)';
}


}

/// @nodoc
abstract mixin class $ChatsLoadedCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory $ChatsLoadedCopyWith(ChatsLoaded value, $Res Function(ChatsLoaded) _then) = _$ChatsLoadedCopyWithImpl;
@useResult
$Res call({
 List<ChatEntity> chats, bool isOffline
});




}
/// @nodoc
class _$ChatsLoadedCopyWithImpl<$Res>
    implements $ChatsLoadedCopyWith<$Res> {
  _$ChatsLoadedCopyWithImpl(this._self, this._then);

  final ChatsLoaded _self;
  final $Res Function(ChatsLoaded) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chats = null,Object? isOffline = null,}) {
  return _then(ChatsLoaded(
chats: null == chats ? _self._chats : chats // ignore: cast_nullable_to_non_nullable
as List<ChatEntity>,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ChatLoaded implements ChatState {
  const ChatLoaded({required this.chat});
  

 final  ChatEntity chat;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatLoadedCopyWith<ChatLoaded> get copyWith => _$ChatLoadedCopyWithImpl<ChatLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatLoaded&&(identical(other.chat, chat) || other.chat == chat));
}


@override
int get hashCode => Object.hash(runtimeType,chat);

@override
String toString() {
  return 'ChatState.chatLoaded(chat: $chat)';
}


}

/// @nodoc
abstract mixin class $ChatLoadedCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory $ChatLoadedCopyWith(ChatLoaded value, $Res Function(ChatLoaded) _then) = _$ChatLoadedCopyWithImpl;
@useResult
$Res call({
 ChatEntity chat
});




}
/// @nodoc
class _$ChatLoadedCopyWithImpl<$Res>
    implements $ChatLoadedCopyWith<$Res> {
  _$ChatLoadedCopyWithImpl(this._self, this._then);

  final ChatLoaded _self;
  final $Res Function(ChatLoaded) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chat = null,}) {
  return _then(ChatLoaded(
chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as ChatEntity,
  ));
}


}

/// @nodoc


class ChatCreated implements ChatState {
  const ChatCreated({required this.chat});
  

 final  ChatEntity chat;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatCreatedCopyWith<ChatCreated> get copyWith => _$ChatCreatedCopyWithImpl<ChatCreated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatCreated&&(identical(other.chat, chat) || other.chat == chat));
}


@override
int get hashCode => Object.hash(runtimeType,chat);

@override
String toString() {
  return 'ChatState.chatCreated(chat: $chat)';
}


}

/// @nodoc
abstract mixin class $ChatCreatedCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory $ChatCreatedCopyWith(ChatCreated value, $Res Function(ChatCreated) _then) = _$ChatCreatedCopyWithImpl;
@useResult
$Res call({
 ChatEntity chat
});




}
/// @nodoc
class _$ChatCreatedCopyWithImpl<$Res>
    implements $ChatCreatedCopyWith<$Res> {
  _$ChatCreatedCopyWithImpl(this._self, this._then);

  final ChatCreated _self;
  final $Res Function(ChatCreated) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chat = null,}) {
  return _then(ChatCreated(
chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as ChatEntity,
  ));
}


}

/// @nodoc


class ChatUpdated implements ChatState {
  const ChatUpdated({required this.chat});
  

 final  ChatEntity chat;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatUpdatedCopyWith<ChatUpdated> get copyWith => _$ChatUpdatedCopyWithImpl<ChatUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatUpdated&&(identical(other.chat, chat) || other.chat == chat));
}


@override
int get hashCode => Object.hash(runtimeType,chat);

@override
String toString() {
  return 'ChatState.chatUpdated(chat: $chat)';
}


}

/// @nodoc
abstract mixin class $ChatUpdatedCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory $ChatUpdatedCopyWith(ChatUpdated value, $Res Function(ChatUpdated) _then) = _$ChatUpdatedCopyWithImpl;
@useResult
$Res call({
 ChatEntity chat
});




}
/// @nodoc
class _$ChatUpdatedCopyWithImpl<$Res>
    implements $ChatUpdatedCopyWith<$Res> {
  _$ChatUpdatedCopyWithImpl(this._self, this._then);

  final ChatUpdated _self;
  final $Res Function(ChatUpdated) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chat = null,}) {
  return _then(ChatUpdated(
chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as ChatEntity,
  ));
}


}

/// @nodoc


class ChatDeleted implements ChatState {
  const ChatDeleted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatDeleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.chatDeleted()';
}


}




/// @nodoc


class MemberAdded implements ChatState {
  const MemberAdded({required this.chat});
  

 final  ChatEntity chat;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberAddedCopyWith<MemberAdded> get copyWith => _$MemberAddedCopyWithImpl<MemberAdded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberAdded&&(identical(other.chat, chat) || other.chat == chat));
}


@override
int get hashCode => Object.hash(runtimeType,chat);

@override
String toString() {
  return 'ChatState.memberAdded(chat: $chat)';
}


}

/// @nodoc
abstract mixin class $MemberAddedCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory $MemberAddedCopyWith(MemberAdded value, $Res Function(MemberAdded) _then) = _$MemberAddedCopyWithImpl;
@useResult
$Res call({
 ChatEntity chat
});




}
/// @nodoc
class _$MemberAddedCopyWithImpl<$Res>
    implements $MemberAddedCopyWith<$Res> {
  _$MemberAddedCopyWithImpl(this._self, this._then);

  final MemberAdded _self;
  final $Res Function(MemberAdded) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chat = null,}) {
  return _then(MemberAdded(
chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as ChatEntity,
  ));
}


}

/// @nodoc


class MemberRemoved implements ChatState {
  const MemberRemoved();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberRemoved);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.memberRemoved()';
}


}




/// @nodoc


class LeftChat implements ChatState {
  const LeftChat();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeftChat);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatState.leftChat()';
}


}




/// @nodoc


class ChatError implements ChatState {
  const ChatError({required this.message});
  

 final  String message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatErrorCopyWith<ChatError> get copyWith => _$ChatErrorCopyWithImpl<ChatError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ChatErrorCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory $ChatErrorCopyWith(ChatError value, $Res Function(ChatError) _then) = _$ChatErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ChatErrorCopyWithImpl<$Res>
    implements $ChatErrorCopyWith<$Res> {
  _$ChatErrorCopyWithImpl(this._self, this._then);

  final ChatError _self;
  final $Res Function(ChatError) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ChatError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ChatSuccess implements ChatState {
  const ChatSuccess({this.message});
  

 final  String? message;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatSuccessCopyWith<ChatSuccess> get copyWith => _$ChatSuccessCopyWithImpl<ChatSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatState.success(message: $message)';
}


}

/// @nodoc
abstract mixin class $ChatSuccessCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory $ChatSuccessCopyWith(ChatSuccess value, $Res Function(ChatSuccess) _then) = _$ChatSuccessCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$ChatSuccessCopyWithImpl<$Res>
    implements $ChatSuccessCopyWith<$Res> {
  _$ChatSuccessCopyWithImpl(this._self, this._then);

  final ChatSuccess _self;
  final $Res Function(ChatSuccess) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(ChatSuccess(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
