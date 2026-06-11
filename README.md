# Chat App — Flutter Client

A real-time mobile chat application built with Flutter, connected to a Node.js backend over REST and Socket.io.

## Features

- **Authentication** — register, login, email verification, forgot/reset password, JWT with auto refresh
- **Real-time messaging** — instant message delivery via Socket.io
- **Reply to messages** — threaded reply preview in conversation
- **Chat management** — create direct and group chats, leave or delete chats
- **Presence** — online/offline status and last-seen timestamps
- **Unread badges** — per-chat unread counts updated in real time
- **File uploads** — attach and download files in conversations
- **Push notifications** — Firebase Cloud Messaging (FCM) for background messages
- **Profile** — view and edit profile, upload avatar

## Tech Stack

| Layer | Library |
|---|---|
| State management | `flutter_bloc` + `freezed` |
| HTTP client | `dio` |
| Real-time | `socket_io_client` |
| Dependency injection | `get_it` |
| Navigation | `go_router` (StatefulShellRoute) |
| Local cache | `hive` |
| Secure storage | `flutter_secure_storage` |
| Push notifications | `firebase_messaging` |

## Prerequisites

- Flutter SDK ≥ 3.x
- A running instance of the [chat backend](https://github.com/your-org/chat-backend) *(update link)*
- A Firebase project with Android/iOS apps configured

## Setup

**1. Clone the repo**

```bash
git clone https://github.com/your-username/chat-user.git
cd chat-user
flutter pub get
```

**2. Create your environment file**

Copy the example and fill in your backend URLs:

```bash
cp .env.example.json .env.json
```

`.env.json` (gitignored):

```json
{
  "BASE_URL": "https://your-backend.up.railway.app/api",
  "SOCKET_IO_BASE_URL": "https://your-backend.up.railway.app"
}
```

**3. Add Firebase config files**

Both files are gitignored — you must supply your own from the Firebase Console:

- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`

**4. Run the app**

```bash
flutter run --dart-define-from-file=.env.json
```

> VS Code users: a pre-configured launch config is included in `.vscode/launch.json` that passes this flag automatically.

## Project Structure

```
lib/
  core/
    constants/        # ApiConstants — reads BASE_URL / SOCKET_IO_BASE_URL from env
    di/               # GetIt registrations
    networking/       # DioClient + auth/refresh-token interceptors
    routes/           # GoRouter config
    services/         # SocketService, AuthService, FCM service
    storage/          # SecureStorage (tokens), Hive (cache)
  features/
    auth/             # Login, register, verify email, forgot/reset password
    chat/             # Chat list, create/delete/leave chats
    messages/         # Conversation, send/receive/reply messages
    profile/          # View and edit profile, avatar upload
```

## Architecture

Clean architecture with `data → domain → presentation` layers per feature.

- **AppBloc** — top-level auth session (authenticated / unauthenticated)
- **AuthBloc** — login/register/verify flows
- **ChatBloc** — singleton at app root; maintains the chat list and unread counts by listening to all socket messages
- **ConversationBloc** — created fresh per conversation route; handles messages, pagination, and presence for the active chat
- **ProfileBloc** — profile view and edits

## Socket Event Flow

```
Backend emits new_message
  → ChatBloc      updates lastMessage + unread badge
  → ConversationBloc  appends message to active conversation

Backend emits unread_count_update
  → ChatBloc      refreshes badge counts

Backend emits user_status
  → ConversationBloc  updates presence indicator
```

## Environment Variables

| Key | Description |
|---|---|
| `BASE_URL` | REST API base URL (include `/api` path) |
| `SOCKET_IO_BASE_URL` | Socket.io base URL (no `/api` path) |

Both fall back to `http://localhost:3000` when the env file is not provided.

## License

MIT
