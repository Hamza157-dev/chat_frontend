# Message Status — Implementation Guide

How sent ✓ / delivered ✓✓ / read 🔵✓✓ ticks are tracked and displayed in the Flutter client.

---

## The Status Enum

Defined in `lib/features/messages/domain/entities/message_entity.dart`:

```dart
enum MessageStatus { sending, sent, delivered, read }
```

Every `MessageEntity` carries a `status` field. This field is **client-side only** — the backend does not return it in message list responses. The frontend assigns and updates it based on local events.

---

## How Each Status Is Assigned

### `sending` — Optimistic UI

When the user taps Send, **before** the HTTP call returns, `ConversationBloc._onSendMessage()` immediately inserts a temporary message into the state with `status: MessageStatus.sending`.

```
User taps Send
  └─► Bloc inserts optimistic message  { id: "temp_...", status: sending }
  └─► UI renders ⏰ clock icon instantly (no network wait)
  └─► POST /messages fires in background
```

If the request **fails**, the optimistic message is removed and an error snackbar is shown. No stale ⏰ tick is ever left in the list.

---

### `sent` — Confirmed by backend

Once `POST /messages` returns `201`, the temporary message is swapped out for the real server message with `status: MessageStatus.sent`.

```
POST /messages → 201 OK  { id: "abc123", ... }
  └─► Bloc removes tempId from list
  └─► Inserts confirmed message  { id: "abc123", status: sent }
  └─► UI renders ✓ single gray tick
```

---

### `delivered` — REST fallback on socket receive

When a `new_message` socket event arrives for a message sent by **someone else**, `ConversationBloc._onReceiveMessage()` fires two best-effort REST calls:

```
Socket  →  new_message { id: "abc123", senderId: "other", chatId: "..." }
  └─► POST /messages/abc123/delivered   ← tells server "I received this"
  └─► POST /messages/chat/:chatId/read-all  ← chat is open, mark all read
```

Both calls use `.catchError((_) {})` — they never crash the app if offline or if the server rejects them.

> **Note:** The sender's own bubble does not currently upgrade to `delivered` automatically because that requires the server to push a socket event back to the sender (see [Completing the Loop](#completing-the-loop) below).

---

### `read` — On conversation open

In `ConversationBloc._onLoadMessages()`, after the message list is fetched and the state is emitted, the bloc fires:

```
Conversation screen opened
  └─► GET /messages/:chatId  →  load list, emit ConversationLoaded
  └─► POST /messages/chat/:chatId/read-all  (best-effort, never fails the load)
```

This clears the **unread badge count** (`GET /messages/unread/count`) so the chat list shows 0 unread for this chat on the next fetch.

---

## What the Sender Sees

Tick icons are rendered inside `_MessageBubble._buildStatusIcon()` and only appear on the **sender's own** messages (`isOwn == true`).

| `MessageStatus` | Icon | Color | Meaning |
|-----------------|------|-------|---------|
| `sending` | `Icons.access_time` | gray | In flight, no server ack yet |
| `sent` | `Icons.done` | gray | Server confirmed the message |
| `delivered` | `Icons.done_all` | gray | Recipient's device received it |
| `read` | `Icons.done_all` | `#4FC3F7` (blue) | Recipient opened the chat |

The receiver's bubbles **never show ticks** — the `isOwn` guard prevents it.

---

## Current Limitation

Right now the sender's own messages stay at `sent` (✓) after sending. They don't upgrade to `delivered` or `read` in real-time because the upgrade requires the server to **push back** to the sender.

The data flow that currently exists:

```
Sender  →  POST /messages  →  Server  →  Socket  →  Recipient
                                                       └─► POST /messages/:id/delivered
                                                       └─► POST /messages/chat/:id/read-all
```

The recipient notifies the server, but the server doesn't yet notify the **sender**.

---

## Completing the Loop

To make `delivered` and `read` ticks upgrade in real-time, add two socket emissions on the backend:

```js
// When recipient calls POST /messages/:messageId/delivered
emitToUser(senderId, 'message_delivered', { messageId })

// When recipient calls POST /messages/chat/:chatId/read-all
emitToUser(senderId, 'messages_read', { chatId })
```

Then on the Flutter side:

**1. Add streams in `SocketService`:**
```dart
final _deliveredController = StreamController<String>.broadcast(); // messageId
final _readController      = StreamController<String>.broadcast(); // chatId

Stream<String> get messageDeliveredStream => _deliveredController.stream;
Stream<String> get messagesReadStream     => _readController.stream;
```

**2. Listen in the socket `connect()` method:**
```dart
_socket!.on('message_delivered', (data) {
  final messageId = (data as Map)['messageId']?.toString();
  if (messageId != null) _deliveredController.add(messageId);
});

_socket!.on('messages_read', (data) {
  final chatId = (data as Map)['chatId']?.toString();
  if (chatId != null) _readController.add(chatId);
});
```

**3. Add a new bloc event:**
```dart
const factory ConversationEvent.updateMessageStatus({
  required String messageId,   // or chatId for bulk read
  required MessageStatus status,
}) = UpdateMessageStatusEvent;
```

**4. Handle it in `ConversationBloc`:**
```dart
void _onUpdateMessageStatus(UpdateMessageStatusEvent event, Emitter emit) {
  final current = state;
  if (current is! ConversationLoaded) return;
  emit(current.copyWith(
    messages: current.messages.map((m) {
      if (m.id == event.messageId) return m.copyWith(status: event.status);
      return m;
    }).toList(),
  ));
}
```

**5. Subscribe in `_onLoadMessages`** alongside the existing `messageStream` subscription.

Once done, the full tick lifecycle becomes live end-to-end: ⏰ → ✓ → ✓✓ → 🔵✓✓.

---

## Files Reference

| File | Role |
|------|------|
| `lib/features/messages/domain/entities/message_entity.dart` | `MessageStatus` enum + `MessageEntity.status` field |
| `lib/features/messages/presentation/bloc/conversation_bloc.dart` | Status assignment logic (optimistic, confirmed, receive) |
| `lib/features/messages/presentation/pages/conversation_page.dart` | `_MessageBubble._buildStatusIcon()` renders the tick |
| `lib/features/messages/data/datasources/message_remote_data_source.dart` | `markDelivered()`, `markAllRead()` REST calls |
| `lib/core/services/socket_service.dart` | Socket subscriptions (extend here for delivered/read events) |
| `lib/core/constants/api_constants.dart` | `readAllMessages`, `messageDelivered`, `messageStatus` endpoints |
