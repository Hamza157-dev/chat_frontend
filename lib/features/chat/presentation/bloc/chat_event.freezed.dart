// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatEvent()';
}


}

/// @nodoc
class $ChatEventCopyWith<$Res>  {
$ChatEventCopyWith(ChatEvent _, $Res Function(ChatEvent) __);
}


/// Adds pattern-matching-related methods to [ChatEvent].
extension ChatEventPatterns on ChatEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetUserChatsEvent value)?  getUserChats,TResult Function( CreateChatEvent value)?  createChat,TResult Function( CreateGroupChatEvent value)?  createGroupChat,TResult Function( GetChatByIdEvent value)?  getChatById,TResult Function( UpdateChatInfoEvent value)?  updateChatInfo,TResult Function( DeleteChatEvent value)?  deleteChat,TResult Function( AddMemberToChatEvent value)?  addMemberToChat,TResult Function( RemoveMemberFromChatEvent value)?  removeMemberFromChat,TResult Function( LeaveChatEvent value)?  leaveChat,TResult Function( ConnectivityChangedChatEvent value)?  connectivityChanged,TResult Function( UnreadCountUpdatedEvent value)?  unreadCountUpdated,TResult Function( NewMessageReceivedEvent value)?  newMessageReceived,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetUserChatsEvent() when getUserChats != null:
return getUserChats(_that);case CreateChatEvent() when createChat != null:
return createChat(_that);case CreateGroupChatEvent() when createGroupChat != null:
return createGroupChat(_that);case GetChatByIdEvent() when getChatById != null:
return getChatById(_that);case UpdateChatInfoEvent() when updateChatInfo != null:
return updateChatInfo(_that);case DeleteChatEvent() when deleteChat != null:
return deleteChat(_that);case AddMemberToChatEvent() when addMemberToChat != null:
return addMemberToChat(_that);case RemoveMemberFromChatEvent() when removeMemberFromChat != null:
return removeMemberFromChat(_that);case LeaveChatEvent() when leaveChat != null:
return leaveChat(_that);case ConnectivityChangedChatEvent() when connectivityChanged != null:
return connectivityChanged(_that);case UnreadCountUpdatedEvent() when unreadCountUpdated != null:
return unreadCountUpdated(_that);case NewMessageReceivedEvent() when newMessageReceived != null:
return newMessageReceived(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetUserChatsEvent value)  getUserChats,required TResult Function( CreateChatEvent value)  createChat,required TResult Function( CreateGroupChatEvent value)  createGroupChat,required TResult Function( GetChatByIdEvent value)  getChatById,required TResult Function( UpdateChatInfoEvent value)  updateChatInfo,required TResult Function( DeleteChatEvent value)  deleteChat,required TResult Function( AddMemberToChatEvent value)  addMemberToChat,required TResult Function( RemoveMemberFromChatEvent value)  removeMemberFromChat,required TResult Function( LeaveChatEvent value)  leaveChat,required TResult Function( ConnectivityChangedChatEvent value)  connectivityChanged,required TResult Function( UnreadCountUpdatedEvent value)  unreadCountUpdated,required TResult Function( NewMessageReceivedEvent value)  newMessageReceived,}){
final _that = this;
switch (_that) {
case GetUserChatsEvent():
return getUserChats(_that);case CreateChatEvent():
return createChat(_that);case CreateGroupChatEvent():
return createGroupChat(_that);case GetChatByIdEvent():
return getChatById(_that);case UpdateChatInfoEvent():
return updateChatInfo(_that);case DeleteChatEvent():
return deleteChat(_that);case AddMemberToChatEvent():
return addMemberToChat(_that);case RemoveMemberFromChatEvent():
return removeMemberFromChat(_that);case LeaveChatEvent():
return leaveChat(_that);case ConnectivityChangedChatEvent():
return connectivityChanged(_that);case UnreadCountUpdatedEvent():
return unreadCountUpdated(_that);case NewMessageReceivedEvent():
return newMessageReceived(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetUserChatsEvent value)?  getUserChats,TResult? Function( CreateChatEvent value)?  createChat,TResult? Function( CreateGroupChatEvent value)?  createGroupChat,TResult? Function( GetChatByIdEvent value)?  getChatById,TResult? Function( UpdateChatInfoEvent value)?  updateChatInfo,TResult? Function( DeleteChatEvent value)?  deleteChat,TResult? Function( AddMemberToChatEvent value)?  addMemberToChat,TResult? Function( RemoveMemberFromChatEvent value)?  removeMemberFromChat,TResult? Function( LeaveChatEvent value)?  leaveChat,TResult? Function( ConnectivityChangedChatEvent value)?  connectivityChanged,TResult? Function( UnreadCountUpdatedEvent value)?  unreadCountUpdated,TResult? Function( NewMessageReceivedEvent value)?  newMessageReceived,}){
final _that = this;
switch (_that) {
case GetUserChatsEvent() when getUserChats != null:
return getUserChats(_that);case CreateChatEvent() when createChat != null:
return createChat(_that);case CreateGroupChatEvent() when createGroupChat != null:
return createGroupChat(_that);case GetChatByIdEvent() when getChatById != null:
return getChatById(_that);case UpdateChatInfoEvent() when updateChatInfo != null:
return updateChatInfo(_that);case DeleteChatEvent() when deleteChat != null:
return deleteChat(_that);case AddMemberToChatEvent() when addMemberToChat != null:
return addMemberToChat(_that);case RemoveMemberFromChatEvent() when removeMemberFromChat != null:
return removeMemberFromChat(_that);case LeaveChatEvent() when leaveChat != null:
return leaveChat(_that);case ConnectivityChangedChatEvent() when connectivityChanged != null:
return connectivityChanged(_that);case UnreadCountUpdatedEvent() when unreadCountUpdated != null:
return unreadCountUpdated(_that);case NewMessageReceivedEvent() when newMessageReceived != null:
return newMessageReceived(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getUserChats,TResult Function( String otherUserPhone)?  createChat,TResult Function( String name,  List<String> memberIds)?  createGroupChat,TResult Function( String chatId)?  getChatById,TResult Function( String chatId,  String name)?  updateChatInfo,TResult Function( String chatId)?  deleteChat,TResult Function( String chatId,  String userId)?  addMemberToChat,TResult Function( String chatId,  String userId)?  removeMemberFromChat,TResult Function( String chatId)?  leaveChat,TResult Function( bool isConnected)?  connectivityChanged,TResult Function( String chatId,  int unreadCount)?  unreadCountUpdated,TResult Function( String chatId,  String content,  String type,  String senderId,  String createdAt)?  newMessageReceived,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetUserChatsEvent() when getUserChats != null:
return getUserChats();case CreateChatEvent() when createChat != null:
return createChat(_that.otherUserPhone);case CreateGroupChatEvent() when createGroupChat != null:
return createGroupChat(_that.name,_that.memberIds);case GetChatByIdEvent() when getChatById != null:
return getChatById(_that.chatId);case UpdateChatInfoEvent() when updateChatInfo != null:
return updateChatInfo(_that.chatId,_that.name);case DeleteChatEvent() when deleteChat != null:
return deleteChat(_that.chatId);case AddMemberToChatEvent() when addMemberToChat != null:
return addMemberToChat(_that.chatId,_that.userId);case RemoveMemberFromChatEvent() when removeMemberFromChat != null:
return removeMemberFromChat(_that.chatId,_that.userId);case LeaveChatEvent() when leaveChat != null:
return leaveChat(_that.chatId);case ConnectivityChangedChatEvent() when connectivityChanged != null:
return connectivityChanged(_that.isConnected);case UnreadCountUpdatedEvent() when unreadCountUpdated != null:
return unreadCountUpdated(_that.chatId,_that.unreadCount);case NewMessageReceivedEvent() when newMessageReceived != null:
return newMessageReceived(_that.chatId,_that.content,_that.type,_that.senderId,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getUserChats,required TResult Function( String otherUserPhone)  createChat,required TResult Function( String name,  List<String> memberIds)  createGroupChat,required TResult Function( String chatId)  getChatById,required TResult Function( String chatId,  String name)  updateChatInfo,required TResult Function( String chatId)  deleteChat,required TResult Function( String chatId,  String userId)  addMemberToChat,required TResult Function( String chatId,  String userId)  removeMemberFromChat,required TResult Function( String chatId)  leaveChat,required TResult Function( bool isConnected)  connectivityChanged,required TResult Function( String chatId,  int unreadCount)  unreadCountUpdated,required TResult Function( String chatId,  String content,  String type,  String senderId,  String createdAt)  newMessageReceived,}) {final _that = this;
switch (_that) {
case GetUserChatsEvent():
return getUserChats();case CreateChatEvent():
return createChat(_that.otherUserPhone);case CreateGroupChatEvent():
return createGroupChat(_that.name,_that.memberIds);case GetChatByIdEvent():
return getChatById(_that.chatId);case UpdateChatInfoEvent():
return updateChatInfo(_that.chatId,_that.name);case DeleteChatEvent():
return deleteChat(_that.chatId);case AddMemberToChatEvent():
return addMemberToChat(_that.chatId,_that.userId);case RemoveMemberFromChatEvent():
return removeMemberFromChat(_that.chatId,_that.userId);case LeaveChatEvent():
return leaveChat(_that.chatId);case ConnectivityChangedChatEvent():
return connectivityChanged(_that.isConnected);case UnreadCountUpdatedEvent():
return unreadCountUpdated(_that.chatId,_that.unreadCount);case NewMessageReceivedEvent():
return newMessageReceived(_that.chatId,_that.content,_that.type,_that.senderId,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getUserChats,TResult? Function( String otherUserPhone)?  createChat,TResult? Function( String name,  List<String> memberIds)?  createGroupChat,TResult? Function( String chatId)?  getChatById,TResult? Function( String chatId,  String name)?  updateChatInfo,TResult? Function( String chatId)?  deleteChat,TResult? Function( String chatId,  String userId)?  addMemberToChat,TResult? Function( String chatId,  String userId)?  removeMemberFromChat,TResult? Function( String chatId)?  leaveChat,TResult? Function( bool isConnected)?  connectivityChanged,TResult? Function( String chatId,  int unreadCount)?  unreadCountUpdated,TResult? Function( String chatId,  String content,  String type,  String senderId,  String createdAt)?  newMessageReceived,}) {final _that = this;
switch (_that) {
case GetUserChatsEvent() when getUserChats != null:
return getUserChats();case CreateChatEvent() when createChat != null:
return createChat(_that.otherUserPhone);case CreateGroupChatEvent() when createGroupChat != null:
return createGroupChat(_that.name,_that.memberIds);case GetChatByIdEvent() when getChatById != null:
return getChatById(_that.chatId);case UpdateChatInfoEvent() when updateChatInfo != null:
return updateChatInfo(_that.chatId,_that.name);case DeleteChatEvent() when deleteChat != null:
return deleteChat(_that.chatId);case AddMemberToChatEvent() when addMemberToChat != null:
return addMemberToChat(_that.chatId,_that.userId);case RemoveMemberFromChatEvent() when removeMemberFromChat != null:
return removeMemberFromChat(_that.chatId,_that.userId);case LeaveChatEvent() when leaveChat != null:
return leaveChat(_that.chatId);case ConnectivityChangedChatEvent() when connectivityChanged != null:
return connectivityChanged(_that.isConnected);case UnreadCountUpdatedEvent() when unreadCountUpdated != null:
return unreadCountUpdated(_that.chatId,_that.unreadCount);case NewMessageReceivedEvent() when newMessageReceived != null:
return newMessageReceived(_that.chatId,_that.content,_that.type,_that.senderId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class GetUserChatsEvent implements ChatEvent {
  const GetUserChatsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetUserChatsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatEvent.getUserChats()';
}


}




/// @nodoc


class CreateChatEvent implements ChatEvent {
  const CreateChatEvent({required this.otherUserPhone});
  

 final  String otherUserPhone;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateChatEventCopyWith<CreateChatEvent> get copyWith => _$CreateChatEventCopyWithImpl<CreateChatEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateChatEvent&&(identical(other.otherUserPhone, otherUserPhone) || other.otherUserPhone == otherUserPhone));
}


@override
int get hashCode => Object.hash(runtimeType,otherUserPhone);

@override
String toString() {
  return 'ChatEvent.createChat(otherUserPhone: $otherUserPhone)';
}


}

/// @nodoc
abstract mixin class $CreateChatEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $CreateChatEventCopyWith(CreateChatEvent value, $Res Function(CreateChatEvent) _then) = _$CreateChatEventCopyWithImpl;
@useResult
$Res call({
 String otherUserPhone
});




}
/// @nodoc
class _$CreateChatEventCopyWithImpl<$Res>
    implements $CreateChatEventCopyWith<$Res> {
  _$CreateChatEventCopyWithImpl(this._self, this._then);

  final CreateChatEvent _self;
  final $Res Function(CreateChatEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? otherUserPhone = null,}) {
  return _then(CreateChatEvent(
otherUserPhone: null == otherUserPhone ? _self.otherUserPhone : otherUserPhone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CreateGroupChatEvent implements ChatEvent {
  const CreateGroupChatEvent({required this.name, required final  List<String> memberIds}): _memberIds = memberIds;
  

 final  String name;
 final  List<String> _memberIds;
 List<String> get memberIds {
  if (_memberIds is EqualUnmodifiableListView) return _memberIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberIds);
}


/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateGroupChatEventCopyWith<CreateGroupChatEvent> get copyWith => _$CreateGroupChatEventCopyWithImpl<CreateGroupChatEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateGroupChatEvent&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._memberIds, _memberIds));
}


@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_memberIds));

@override
String toString() {
  return 'ChatEvent.createGroupChat(name: $name, memberIds: $memberIds)';
}


}

/// @nodoc
abstract mixin class $CreateGroupChatEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $CreateGroupChatEventCopyWith(CreateGroupChatEvent value, $Res Function(CreateGroupChatEvent) _then) = _$CreateGroupChatEventCopyWithImpl;
@useResult
$Res call({
 String name, List<String> memberIds
});




}
/// @nodoc
class _$CreateGroupChatEventCopyWithImpl<$Res>
    implements $CreateGroupChatEventCopyWith<$Res> {
  _$CreateGroupChatEventCopyWithImpl(this._self, this._then);

  final CreateGroupChatEvent _self;
  final $Res Function(CreateGroupChatEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? memberIds = null,}) {
  return _then(CreateGroupChatEvent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,memberIds: null == memberIds ? _self._memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class GetChatByIdEvent implements ChatEvent {
  const GetChatByIdEvent({required this.chatId});
  

 final  String chatId;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetChatByIdEventCopyWith<GetChatByIdEvent> get copyWith => _$GetChatByIdEventCopyWithImpl<GetChatByIdEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetChatByIdEvent&&(identical(other.chatId, chatId) || other.chatId == chatId));
}


@override
int get hashCode => Object.hash(runtimeType,chatId);

@override
String toString() {
  return 'ChatEvent.getChatById(chatId: $chatId)';
}


}

/// @nodoc
abstract mixin class $GetChatByIdEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $GetChatByIdEventCopyWith(GetChatByIdEvent value, $Res Function(GetChatByIdEvent) _then) = _$GetChatByIdEventCopyWithImpl;
@useResult
$Res call({
 String chatId
});




}
/// @nodoc
class _$GetChatByIdEventCopyWithImpl<$Res>
    implements $GetChatByIdEventCopyWith<$Res> {
  _$GetChatByIdEventCopyWithImpl(this._self, this._then);

  final GetChatByIdEvent _self;
  final $Res Function(GetChatByIdEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,}) {
  return _then(GetChatByIdEvent(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateChatInfoEvent implements ChatEvent {
  const UpdateChatInfoEvent({required this.chatId, required this.name});
  

 final  String chatId;
 final  String name;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateChatInfoEventCopyWith<UpdateChatInfoEvent> get copyWith => _$UpdateChatInfoEventCopyWithImpl<UpdateChatInfoEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateChatInfoEvent&&(identical(other.chatId, chatId) || other.chatId == chatId)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,chatId,name);

@override
String toString() {
  return 'ChatEvent.updateChatInfo(chatId: $chatId, name: $name)';
}


}

/// @nodoc
abstract mixin class $UpdateChatInfoEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $UpdateChatInfoEventCopyWith(UpdateChatInfoEvent value, $Res Function(UpdateChatInfoEvent) _then) = _$UpdateChatInfoEventCopyWithImpl;
@useResult
$Res call({
 String chatId, String name
});




}
/// @nodoc
class _$UpdateChatInfoEventCopyWithImpl<$Res>
    implements $UpdateChatInfoEventCopyWith<$Res> {
  _$UpdateChatInfoEventCopyWithImpl(this._self, this._then);

  final UpdateChatInfoEvent _self;
  final $Res Function(UpdateChatInfoEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,Object? name = null,}) {
  return _then(UpdateChatInfoEvent(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DeleteChatEvent implements ChatEvent {
  const DeleteChatEvent({required this.chatId});
  

 final  String chatId;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteChatEventCopyWith<DeleteChatEvent> get copyWith => _$DeleteChatEventCopyWithImpl<DeleteChatEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteChatEvent&&(identical(other.chatId, chatId) || other.chatId == chatId));
}


@override
int get hashCode => Object.hash(runtimeType,chatId);

@override
String toString() {
  return 'ChatEvent.deleteChat(chatId: $chatId)';
}


}

/// @nodoc
abstract mixin class $DeleteChatEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $DeleteChatEventCopyWith(DeleteChatEvent value, $Res Function(DeleteChatEvent) _then) = _$DeleteChatEventCopyWithImpl;
@useResult
$Res call({
 String chatId
});




}
/// @nodoc
class _$DeleteChatEventCopyWithImpl<$Res>
    implements $DeleteChatEventCopyWith<$Res> {
  _$DeleteChatEventCopyWithImpl(this._self, this._then);

  final DeleteChatEvent _self;
  final $Res Function(DeleteChatEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,}) {
  return _then(DeleteChatEvent(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AddMemberToChatEvent implements ChatEvent {
  const AddMemberToChatEvent({required this.chatId, required this.userId});
  

 final  String chatId;
 final  String userId;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddMemberToChatEventCopyWith<AddMemberToChatEvent> get copyWith => _$AddMemberToChatEventCopyWithImpl<AddMemberToChatEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddMemberToChatEvent&&(identical(other.chatId, chatId) || other.chatId == chatId)&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,chatId,userId);

@override
String toString() {
  return 'ChatEvent.addMemberToChat(chatId: $chatId, userId: $userId)';
}


}

/// @nodoc
abstract mixin class $AddMemberToChatEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $AddMemberToChatEventCopyWith(AddMemberToChatEvent value, $Res Function(AddMemberToChatEvent) _then) = _$AddMemberToChatEventCopyWithImpl;
@useResult
$Res call({
 String chatId, String userId
});




}
/// @nodoc
class _$AddMemberToChatEventCopyWithImpl<$Res>
    implements $AddMemberToChatEventCopyWith<$Res> {
  _$AddMemberToChatEventCopyWithImpl(this._self, this._then);

  final AddMemberToChatEvent _self;
  final $Res Function(AddMemberToChatEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,Object? userId = null,}) {
  return _then(AddMemberToChatEvent(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RemoveMemberFromChatEvent implements ChatEvent {
  const RemoveMemberFromChatEvent({required this.chatId, required this.userId});
  

 final  String chatId;
 final  String userId;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveMemberFromChatEventCopyWith<RemoveMemberFromChatEvent> get copyWith => _$RemoveMemberFromChatEventCopyWithImpl<RemoveMemberFromChatEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveMemberFromChatEvent&&(identical(other.chatId, chatId) || other.chatId == chatId)&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,chatId,userId);

@override
String toString() {
  return 'ChatEvent.removeMemberFromChat(chatId: $chatId, userId: $userId)';
}


}

/// @nodoc
abstract mixin class $RemoveMemberFromChatEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $RemoveMemberFromChatEventCopyWith(RemoveMemberFromChatEvent value, $Res Function(RemoveMemberFromChatEvent) _then) = _$RemoveMemberFromChatEventCopyWithImpl;
@useResult
$Res call({
 String chatId, String userId
});




}
/// @nodoc
class _$RemoveMemberFromChatEventCopyWithImpl<$Res>
    implements $RemoveMemberFromChatEventCopyWith<$Res> {
  _$RemoveMemberFromChatEventCopyWithImpl(this._self, this._then);

  final RemoveMemberFromChatEvent _self;
  final $Res Function(RemoveMemberFromChatEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,Object? userId = null,}) {
  return _then(RemoveMemberFromChatEvent(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LeaveChatEvent implements ChatEvent {
  const LeaveChatEvent({required this.chatId});
  

 final  String chatId;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveChatEventCopyWith<LeaveChatEvent> get copyWith => _$LeaveChatEventCopyWithImpl<LeaveChatEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveChatEvent&&(identical(other.chatId, chatId) || other.chatId == chatId));
}


@override
int get hashCode => Object.hash(runtimeType,chatId);

@override
String toString() {
  return 'ChatEvent.leaveChat(chatId: $chatId)';
}


}

/// @nodoc
abstract mixin class $LeaveChatEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $LeaveChatEventCopyWith(LeaveChatEvent value, $Res Function(LeaveChatEvent) _then) = _$LeaveChatEventCopyWithImpl;
@useResult
$Res call({
 String chatId
});




}
/// @nodoc
class _$LeaveChatEventCopyWithImpl<$Res>
    implements $LeaveChatEventCopyWith<$Res> {
  _$LeaveChatEventCopyWithImpl(this._self, this._then);

  final LeaveChatEvent _self;
  final $Res Function(LeaveChatEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,}) {
  return _then(LeaveChatEvent(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ConnectivityChangedChatEvent implements ChatEvent {
  const ConnectivityChangedChatEvent({required this.isConnected});
  

 final  bool isConnected;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectivityChangedChatEventCopyWith<ConnectivityChangedChatEvent> get copyWith => _$ConnectivityChangedChatEventCopyWithImpl<ConnectivityChangedChatEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectivityChangedChatEvent&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected));
}


@override
int get hashCode => Object.hash(runtimeType,isConnected);

@override
String toString() {
  return 'ChatEvent.connectivityChanged(isConnected: $isConnected)';
}


}

/// @nodoc
abstract mixin class $ConnectivityChangedChatEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $ConnectivityChangedChatEventCopyWith(ConnectivityChangedChatEvent value, $Res Function(ConnectivityChangedChatEvent) _then) = _$ConnectivityChangedChatEventCopyWithImpl;
@useResult
$Res call({
 bool isConnected
});




}
/// @nodoc
class _$ConnectivityChangedChatEventCopyWithImpl<$Res>
    implements $ConnectivityChangedChatEventCopyWith<$Res> {
  _$ConnectivityChangedChatEventCopyWithImpl(this._self, this._then);

  final ConnectivityChangedChatEvent _self;
  final $Res Function(ConnectivityChangedChatEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isConnected = null,}) {
  return _then(ConnectivityChangedChatEvent(
isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class UnreadCountUpdatedEvent implements ChatEvent {
  const UnreadCountUpdatedEvent({required this.chatId, required this.unreadCount});
  

 final  String chatId;
 final  int unreadCount;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnreadCountUpdatedEventCopyWith<UnreadCountUpdatedEvent> get copyWith => _$UnreadCountUpdatedEventCopyWithImpl<UnreadCountUpdatedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnreadCountUpdatedEvent&&(identical(other.chatId, chatId) || other.chatId == chatId)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
}


@override
int get hashCode => Object.hash(runtimeType,chatId,unreadCount);

@override
String toString() {
  return 'ChatEvent.unreadCountUpdated(chatId: $chatId, unreadCount: $unreadCount)';
}


}

/// @nodoc
abstract mixin class $UnreadCountUpdatedEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $UnreadCountUpdatedEventCopyWith(UnreadCountUpdatedEvent value, $Res Function(UnreadCountUpdatedEvent) _then) = _$UnreadCountUpdatedEventCopyWithImpl;
@useResult
$Res call({
 String chatId, int unreadCount
});




}
/// @nodoc
class _$UnreadCountUpdatedEventCopyWithImpl<$Res>
    implements $UnreadCountUpdatedEventCopyWith<$Res> {
  _$UnreadCountUpdatedEventCopyWithImpl(this._self, this._then);

  final UnreadCountUpdatedEvent _self;
  final $Res Function(UnreadCountUpdatedEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,Object? unreadCount = null,}) {
  return _then(UnreadCountUpdatedEvent(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class NewMessageReceivedEvent implements ChatEvent {
  const NewMessageReceivedEvent({required this.chatId, required this.content, required this.type, required this.senderId, required this.createdAt});
  

 final  String chatId;
 final  String content;
 final  String type;
 final  String senderId;
 final  String createdAt;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewMessageReceivedEventCopyWith<NewMessageReceivedEvent> get copyWith => _$NewMessageReceivedEventCopyWithImpl<NewMessageReceivedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewMessageReceivedEvent&&(identical(other.chatId, chatId) || other.chatId == chatId)&&(identical(other.content, content) || other.content == content)&&(identical(other.type, type) || other.type == type)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,chatId,content,type,senderId,createdAt);

@override
String toString() {
  return 'ChatEvent.newMessageReceived(chatId: $chatId, content: $content, type: $type, senderId: $senderId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $NewMessageReceivedEventCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $NewMessageReceivedEventCopyWith(NewMessageReceivedEvent value, $Res Function(NewMessageReceivedEvent) _then) = _$NewMessageReceivedEventCopyWithImpl;
@useResult
$Res call({
 String chatId, String content, String type, String senderId, String createdAt
});




}
/// @nodoc
class _$NewMessageReceivedEventCopyWithImpl<$Res>
    implements $NewMessageReceivedEventCopyWith<$Res> {
  _$NewMessageReceivedEventCopyWithImpl(this._self, this._then);

  final NewMessageReceivedEvent _self;
  final $Res Function(NewMessageReceivedEvent) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,Object? content = null,Object? type = null,Object? senderId = null,Object? createdAt = null,}) {
  return _then(NewMessageReceivedEvent(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
