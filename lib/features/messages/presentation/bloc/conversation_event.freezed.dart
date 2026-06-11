// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConversationEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConversationEvent()';
}


}

/// @nodoc
class $ConversationEventCopyWith<$Res>  {
$ConversationEventCopyWith(ConversationEvent _, $Res Function(ConversationEvent) __);
}


/// Adds pattern-matching-related methods to [ConversationEvent].
extension ConversationEventPatterns on ConversationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadMessagesEvent value)?  loadMessages,TResult Function( LoadMoreMessagesEvent value)?  loadMoreMessages,TResult Function( SendMessageEvent value)?  sendMessage,TResult Function( ReceiveMessageEvent value)?  receiveMessage,TResult Function( EditMessageEvent value)?  editMessage,TResult Function( DeleteMessageEvent value)?  deleteMessage,TResult Function( ConnectivityChangedConversationEvent value)?  connectivityChanged,TResult Function( PresenceUpdatedEvent value)?  presenceUpdated,TResult Function( SendImageEvent value)?  sendImage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadMessagesEvent() when loadMessages != null:
return loadMessages(_that);case LoadMoreMessagesEvent() when loadMoreMessages != null:
return loadMoreMessages(_that);case SendMessageEvent() when sendMessage != null:
return sendMessage(_that);case ReceiveMessageEvent() when receiveMessage != null:
return receiveMessage(_that);case EditMessageEvent() when editMessage != null:
return editMessage(_that);case DeleteMessageEvent() when deleteMessage != null:
return deleteMessage(_that);case ConnectivityChangedConversationEvent() when connectivityChanged != null:
return connectivityChanged(_that);case PresenceUpdatedEvent() when presenceUpdated != null:
return presenceUpdated(_that);case SendImageEvent() when sendImage != null:
return sendImage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadMessagesEvent value)  loadMessages,required TResult Function( LoadMoreMessagesEvent value)  loadMoreMessages,required TResult Function( SendMessageEvent value)  sendMessage,required TResult Function( ReceiveMessageEvent value)  receiveMessage,required TResult Function( EditMessageEvent value)  editMessage,required TResult Function( DeleteMessageEvent value)  deleteMessage,required TResult Function( ConnectivityChangedConversationEvent value)  connectivityChanged,required TResult Function( PresenceUpdatedEvent value)  presenceUpdated,required TResult Function( SendImageEvent value)  sendImage,}){
final _that = this;
switch (_that) {
case LoadMessagesEvent():
return loadMessages(_that);case LoadMoreMessagesEvent():
return loadMoreMessages(_that);case SendMessageEvent():
return sendMessage(_that);case ReceiveMessageEvent():
return receiveMessage(_that);case EditMessageEvent():
return editMessage(_that);case DeleteMessageEvent():
return deleteMessage(_that);case ConnectivityChangedConversationEvent():
return connectivityChanged(_that);case PresenceUpdatedEvent():
return presenceUpdated(_that);case SendImageEvent():
return sendImage(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadMessagesEvent value)?  loadMessages,TResult? Function( LoadMoreMessagesEvent value)?  loadMoreMessages,TResult? Function( SendMessageEvent value)?  sendMessage,TResult? Function( ReceiveMessageEvent value)?  receiveMessage,TResult? Function( EditMessageEvent value)?  editMessage,TResult? Function( DeleteMessageEvent value)?  deleteMessage,TResult? Function( ConnectivityChangedConversationEvent value)?  connectivityChanged,TResult? Function( PresenceUpdatedEvent value)?  presenceUpdated,TResult? Function( SendImageEvent value)?  sendImage,}){
final _that = this;
switch (_that) {
case LoadMessagesEvent() when loadMessages != null:
return loadMessages(_that);case LoadMoreMessagesEvent() when loadMoreMessages != null:
return loadMoreMessages(_that);case SendMessageEvent() when sendMessage != null:
return sendMessage(_that);case ReceiveMessageEvent() when receiveMessage != null:
return receiveMessage(_that);case EditMessageEvent() when editMessage != null:
return editMessage(_that);case DeleteMessageEvent() when deleteMessage != null:
return deleteMessage(_that);case ConnectivityChangedConversationEvent() when connectivityChanged != null:
return connectivityChanged(_that);case PresenceUpdatedEvent() when presenceUpdated != null:
return presenceUpdated(_that);case SendImageEvent() when sendImage != null:
return sendImage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String chatId)?  loadMessages,TResult Function()?  loadMoreMessages,TResult Function( String content,  String type,  String? replyToId)?  sendMessage,TResult Function( MessageEntity message)?  receiveMessage,TResult Function( String messageId,  String content)?  editMessage,TResult Function( String messageId)?  deleteMessage,TResult Function( bool isConnected)?  connectivityChanged,TResult Function( bool isOnline,  DateTime? lastSeen)?  presenceUpdated,TResult Function( String filePath,  String? replyToId)?  sendImage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadMessagesEvent() when loadMessages != null:
return loadMessages(_that.chatId);case LoadMoreMessagesEvent() when loadMoreMessages != null:
return loadMoreMessages();case SendMessageEvent() when sendMessage != null:
return sendMessage(_that.content,_that.type,_that.replyToId);case ReceiveMessageEvent() when receiveMessage != null:
return receiveMessage(_that.message);case EditMessageEvent() when editMessage != null:
return editMessage(_that.messageId,_that.content);case DeleteMessageEvent() when deleteMessage != null:
return deleteMessage(_that.messageId);case ConnectivityChangedConversationEvent() when connectivityChanged != null:
return connectivityChanged(_that.isConnected);case PresenceUpdatedEvent() when presenceUpdated != null:
return presenceUpdated(_that.isOnline,_that.lastSeen);case SendImageEvent() when sendImage != null:
return sendImage(_that.filePath,_that.replyToId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String chatId)  loadMessages,required TResult Function()  loadMoreMessages,required TResult Function( String content,  String type,  String? replyToId)  sendMessage,required TResult Function( MessageEntity message)  receiveMessage,required TResult Function( String messageId,  String content)  editMessage,required TResult Function( String messageId)  deleteMessage,required TResult Function( bool isConnected)  connectivityChanged,required TResult Function( bool isOnline,  DateTime? lastSeen)  presenceUpdated,required TResult Function( String filePath,  String? replyToId)  sendImage,}) {final _that = this;
switch (_that) {
case LoadMessagesEvent():
return loadMessages(_that.chatId);case LoadMoreMessagesEvent():
return loadMoreMessages();case SendMessageEvent():
return sendMessage(_that.content,_that.type,_that.replyToId);case ReceiveMessageEvent():
return receiveMessage(_that.message);case EditMessageEvent():
return editMessage(_that.messageId,_that.content);case DeleteMessageEvent():
return deleteMessage(_that.messageId);case ConnectivityChangedConversationEvent():
return connectivityChanged(_that.isConnected);case PresenceUpdatedEvent():
return presenceUpdated(_that.isOnline,_that.lastSeen);case SendImageEvent():
return sendImage(_that.filePath,_that.replyToId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String chatId)?  loadMessages,TResult? Function()?  loadMoreMessages,TResult? Function( String content,  String type,  String? replyToId)?  sendMessage,TResult? Function( MessageEntity message)?  receiveMessage,TResult? Function( String messageId,  String content)?  editMessage,TResult? Function( String messageId)?  deleteMessage,TResult? Function( bool isConnected)?  connectivityChanged,TResult? Function( bool isOnline,  DateTime? lastSeen)?  presenceUpdated,TResult? Function( String filePath,  String? replyToId)?  sendImage,}) {final _that = this;
switch (_that) {
case LoadMessagesEvent() when loadMessages != null:
return loadMessages(_that.chatId);case LoadMoreMessagesEvent() when loadMoreMessages != null:
return loadMoreMessages();case SendMessageEvent() when sendMessage != null:
return sendMessage(_that.content,_that.type,_that.replyToId);case ReceiveMessageEvent() when receiveMessage != null:
return receiveMessage(_that.message);case EditMessageEvent() when editMessage != null:
return editMessage(_that.messageId,_that.content);case DeleteMessageEvent() when deleteMessage != null:
return deleteMessage(_that.messageId);case ConnectivityChangedConversationEvent() when connectivityChanged != null:
return connectivityChanged(_that.isConnected);case PresenceUpdatedEvent() when presenceUpdated != null:
return presenceUpdated(_that.isOnline,_that.lastSeen);case SendImageEvent() when sendImage != null:
return sendImage(_that.filePath,_that.replyToId);case _:
  return null;

}
}

}

/// @nodoc


class LoadMessagesEvent implements ConversationEvent {
  const LoadMessagesEvent({required this.chatId});
  

 final  String chatId;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadMessagesEventCopyWith<LoadMessagesEvent> get copyWith => _$LoadMessagesEventCopyWithImpl<LoadMessagesEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadMessagesEvent&&(identical(other.chatId, chatId) || other.chatId == chatId));
}


@override
int get hashCode => Object.hash(runtimeType,chatId);

@override
String toString() {
  return 'ConversationEvent.loadMessages(chatId: $chatId)';
}


}

/// @nodoc
abstract mixin class $LoadMessagesEventCopyWith<$Res> implements $ConversationEventCopyWith<$Res> {
  factory $LoadMessagesEventCopyWith(LoadMessagesEvent value, $Res Function(LoadMessagesEvent) _then) = _$LoadMessagesEventCopyWithImpl;
@useResult
$Res call({
 String chatId
});




}
/// @nodoc
class _$LoadMessagesEventCopyWithImpl<$Res>
    implements $LoadMessagesEventCopyWith<$Res> {
  _$LoadMessagesEventCopyWithImpl(this._self, this._then);

  final LoadMessagesEvent _self;
  final $Res Function(LoadMessagesEvent) _then;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,}) {
  return _then(LoadMessagesEvent(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoadMoreMessagesEvent implements ConversationEvent {
  const LoadMoreMessagesEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadMoreMessagesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConversationEvent.loadMoreMessages()';
}


}




/// @nodoc


class SendMessageEvent implements ConversationEvent {
  const SendMessageEvent({required this.content, this.type = 'text', this.replyToId});
  

 final  String content;
@JsonKey() final  String type;
 final  String? replyToId;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SendMessageEventCopyWith<SendMessageEvent> get copyWith => _$SendMessageEventCopyWithImpl<SendMessageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SendMessageEvent&&(identical(other.content, content) || other.content == content)&&(identical(other.type, type) || other.type == type)&&(identical(other.replyToId, replyToId) || other.replyToId == replyToId));
}


@override
int get hashCode => Object.hash(runtimeType,content,type,replyToId);

@override
String toString() {
  return 'ConversationEvent.sendMessage(content: $content, type: $type, replyToId: $replyToId)';
}


}

/// @nodoc
abstract mixin class $SendMessageEventCopyWith<$Res> implements $ConversationEventCopyWith<$Res> {
  factory $SendMessageEventCopyWith(SendMessageEvent value, $Res Function(SendMessageEvent) _then) = _$SendMessageEventCopyWithImpl;
@useResult
$Res call({
 String content, String type, String? replyToId
});




}
/// @nodoc
class _$SendMessageEventCopyWithImpl<$Res>
    implements $SendMessageEventCopyWith<$Res> {
  _$SendMessageEventCopyWithImpl(this._self, this._then);

  final SendMessageEvent _self;
  final $Res Function(SendMessageEvent) _then;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? content = null,Object? type = null,Object? replyToId = freezed,}) {
  return _then(SendMessageEvent(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,replyToId: freezed == replyToId ? _self.replyToId : replyToId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class ReceiveMessageEvent implements ConversationEvent {
  const ReceiveMessageEvent({required this.message});
  

 final  MessageEntity message;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceiveMessageEventCopyWith<ReceiveMessageEvent> get copyWith => _$ReceiveMessageEventCopyWithImpl<ReceiveMessageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceiveMessageEvent&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ConversationEvent.receiveMessage(message: $message)';
}


}

/// @nodoc
abstract mixin class $ReceiveMessageEventCopyWith<$Res> implements $ConversationEventCopyWith<$Res> {
  factory $ReceiveMessageEventCopyWith(ReceiveMessageEvent value, $Res Function(ReceiveMessageEvent) _then) = _$ReceiveMessageEventCopyWithImpl;
@useResult
$Res call({
 MessageEntity message
});




}
/// @nodoc
class _$ReceiveMessageEventCopyWithImpl<$Res>
    implements $ReceiveMessageEventCopyWith<$Res> {
  _$ReceiveMessageEventCopyWithImpl(this._self, this._then);

  final ReceiveMessageEvent _self;
  final $Res Function(ReceiveMessageEvent) _then;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ReceiveMessageEvent(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as MessageEntity,
  ));
}


}

/// @nodoc


class EditMessageEvent implements ConversationEvent {
  const EditMessageEvent({required this.messageId, required this.content});
  

 final  String messageId;
 final  String content;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditMessageEventCopyWith<EditMessageEvent> get copyWith => _$EditMessageEventCopyWithImpl<EditMessageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditMessageEvent&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,messageId,content);

@override
String toString() {
  return 'ConversationEvent.editMessage(messageId: $messageId, content: $content)';
}


}

/// @nodoc
abstract mixin class $EditMessageEventCopyWith<$Res> implements $ConversationEventCopyWith<$Res> {
  factory $EditMessageEventCopyWith(EditMessageEvent value, $Res Function(EditMessageEvent) _then) = _$EditMessageEventCopyWithImpl;
@useResult
$Res call({
 String messageId, String content
});




}
/// @nodoc
class _$EditMessageEventCopyWithImpl<$Res>
    implements $EditMessageEventCopyWith<$Res> {
  _$EditMessageEventCopyWithImpl(this._self, this._then);

  final EditMessageEvent _self;
  final $Res Function(EditMessageEvent) _then;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageId = null,Object? content = null,}) {
  return _then(EditMessageEvent(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DeleteMessageEvent implements ConversationEvent {
  const DeleteMessageEvent({required this.messageId});
  

 final  String messageId;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteMessageEventCopyWith<DeleteMessageEvent> get copyWith => _$DeleteMessageEventCopyWithImpl<DeleteMessageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteMessageEvent&&(identical(other.messageId, messageId) || other.messageId == messageId));
}


@override
int get hashCode => Object.hash(runtimeType,messageId);

@override
String toString() {
  return 'ConversationEvent.deleteMessage(messageId: $messageId)';
}


}

/// @nodoc
abstract mixin class $DeleteMessageEventCopyWith<$Res> implements $ConversationEventCopyWith<$Res> {
  factory $DeleteMessageEventCopyWith(DeleteMessageEvent value, $Res Function(DeleteMessageEvent) _then) = _$DeleteMessageEventCopyWithImpl;
@useResult
$Res call({
 String messageId
});




}
/// @nodoc
class _$DeleteMessageEventCopyWithImpl<$Res>
    implements $DeleteMessageEventCopyWith<$Res> {
  _$DeleteMessageEventCopyWithImpl(this._self, this._then);

  final DeleteMessageEvent _self;
  final $Res Function(DeleteMessageEvent) _then;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageId = null,}) {
  return _then(DeleteMessageEvent(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ConnectivityChangedConversationEvent implements ConversationEvent {
  const ConnectivityChangedConversationEvent({required this.isConnected});
  

 final  bool isConnected;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectivityChangedConversationEventCopyWith<ConnectivityChangedConversationEvent> get copyWith => _$ConnectivityChangedConversationEventCopyWithImpl<ConnectivityChangedConversationEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectivityChangedConversationEvent&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected));
}


@override
int get hashCode => Object.hash(runtimeType,isConnected);

@override
String toString() {
  return 'ConversationEvent.connectivityChanged(isConnected: $isConnected)';
}


}

/// @nodoc
abstract mixin class $ConnectivityChangedConversationEventCopyWith<$Res> implements $ConversationEventCopyWith<$Res> {
  factory $ConnectivityChangedConversationEventCopyWith(ConnectivityChangedConversationEvent value, $Res Function(ConnectivityChangedConversationEvent) _then) = _$ConnectivityChangedConversationEventCopyWithImpl;
@useResult
$Res call({
 bool isConnected
});




}
/// @nodoc
class _$ConnectivityChangedConversationEventCopyWithImpl<$Res>
    implements $ConnectivityChangedConversationEventCopyWith<$Res> {
  _$ConnectivityChangedConversationEventCopyWithImpl(this._self, this._then);

  final ConnectivityChangedConversationEvent _self;
  final $Res Function(ConnectivityChangedConversationEvent) _then;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isConnected = null,}) {
  return _then(ConnectivityChangedConversationEvent(
isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class PresenceUpdatedEvent implements ConversationEvent {
  const PresenceUpdatedEvent({required this.isOnline, this.lastSeen});
  

 final  bool isOnline;
 final  DateTime? lastSeen;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PresenceUpdatedEventCopyWith<PresenceUpdatedEvent> get copyWith => _$PresenceUpdatedEventCopyWithImpl<PresenceUpdatedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PresenceUpdatedEvent&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.lastSeen, lastSeen) || other.lastSeen == lastSeen));
}


@override
int get hashCode => Object.hash(runtimeType,isOnline,lastSeen);

@override
String toString() {
  return 'ConversationEvent.presenceUpdated(isOnline: $isOnline, lastSeen: $lastSeen)';
}


}

/// @nodoc
abstract mixin class $PresenceUpdatedEventCopyWith<$Res> implements $ConversationEventCopyWith<$Res> {
  factory $PresenceUpdatedEventCopyWith(PresenceUpdatedEvent value, $Res Function(PresenceUpdatedEvent) _then) = _$PresenceUpdatedEventCopyWithImpl;
@useResult
$Res call({
 bool isOnline, DateTime? lastSeen
});




}
/// @nodoc
class _$PresenceUpdatedEventCopyWithImpl<$Res>
    implements $PresenceUpdatedEventCopyWith<$Res> {
  _$PresenceUpdatedEventCopyWithImpl(this._self, this._then);

  final PresenceUpdatedEvent _self;
  final $Res Function(PresenceUpdatedEvent) _then;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isOnline = null,Object? lastSeen = freezed,}) {
  return _then(PresenceUpdatedEvent(
isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,lastSeen: freezed == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class SendImageEvent implements ConversationEvent {
  const SendImageEvent({required this.filePath, this.replyToId});
  

 final  String filePath;
 final  String? replyToId;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SendImageEventCopyWith<SendImageEvent> get copyWith => _$SendImageEventCopyWithImpl<SendImageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SendImageEvent&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.replyToId, replyToId) || other.replyToId == replyToId));
}


@override
int get hashCode => Object.hash(runtimeType,filePath,replyToId);

@override
String toString() {
  return 'ConversationEvent.sendImage(filePath: $filePath, replyToId: $replyToId)';
}


}

/// @nodoc
abstract mixin class $SendImageEventCopyWith<$Res> implements $ConversationEventCopyWith<$Res> {
  factory $SendImageEventCopyWith(SendImageEvent value, $Res Function(SendImageEvent) _then) = _$SendImageEventCopyWithImpl;
@useResult
$Res call({
 String filePath, String? replyToId
});




}
/// @nodoc
class _$SendImageEventCopyWithImpl<$Res>
    implements $SendImageEventCopyWith<$Res> {
  _$SendImageEventCopyWithImpl(this._self, this._then);

  final SendImageEvent _self;
  final $Res Function(SendImageEvent) _then;

/// Create a copy of ConversationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filePath = null,Object? replyToId = freezed,}) {
  return _then(SendImageEvent(
filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,replyToId: freezed == replyToId ? _self.replyToId : replyToId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
