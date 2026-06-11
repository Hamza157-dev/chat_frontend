# Frontend Integration Guide

Simple reference for integrating the chat backend. Base URL: `http://<host>:<port>/api` (e.g. `http://localhost:3000/api`).

---

## Auth (send token)

- Send the **access token** on every request except Auth routes.
- **Headers:** `Authorization: Bearer <accessToken>`
- **Storage:** Store `accessToken` and `refreshToken` from Login or Refresh Token response.
- **Refresh on 401:** When any request returns 401, call **Refresh Token** with `refreshToken`, then retry the request once. If refresh fails, redirect to login.
- **Login response:** `accessToken`, `refreshToken`, `id`, `username`, `email`, `role`, `phone`, (optional) `message`.
- **Register response:** User object (no tokens until email is verified). User must call **Verify Email** with the OTP code sent by email, then **Login**.

---

## Auth Routes (no token)

| Method | Path | Body | Notes |
|--------|------|------|------|
| POST | `/auth/register` | `username`, `email`, `password`, (optional) `phone` | Returns user + message; verify email next |
| POST | `/auth/login` | `email`, `password` | Returns user + tokens (or 403 if not verified) |
| POST | `/auth/verify-email` | `email`, `code` | OTP code from email |
| POST | `/auth/resend-otp` | `email` | Resend OTP |
| POST | `/auth/forgot-password` | `email` | Sends reset OTP to email |
| POST | `/auth/reset-password` | `email`, `code`, `password` | OTP + new password |
| POST | `/auth/refresh-token` | `refreshToken` | Returns new tokens |
| POST | `/auth/logout` | `refreshToken` | Invalidates refresh token |
| POST | `/auth/logout-all` | — | Auth required; invalidates all refresh tokens for user |

**Special treatment:** Verify Email and Reset Password require the **OTP code** sent to the user’s email. Register does not return tokens until the user has verified email.

---

## Users

| Method | Path | Auth | Body / Params | Notes |
|--------|------|------|----------------|-------|
| GET | `/users/me` | Yes | — | Current user profile |
| PUT | `/users/me` | Yes | `username`, `email`, `phone` (optional) | Update profile |
| POST | `/users/me/fcm-token` | Yes | `fcmToken` | Register device for push notifications |
| GET | `/users` | Admin | — | List all users |
| GET | `/users/:userId` | Admin | — | Get user by id |
| PUT | `/users/:userId` | Admin | `username`, `email`, `phone`, `role`, `isBanned` | Update user |
| DELETE | `/users/:userId` | Admin | — | Delete user |

**Special treatment:** FCM token is optional. If you use push notifications, register the token after login and update it when it changes. Backend uses it for in-app and FCM push.

---

## Chats

| Method | Path | Auth | Body / Params | Notes |
|--------|------|------|----------------|-------|
| POST | `/chats` | Yes | `otherUserPhone` | Create 1-1 chat by other user’s phone |
| POST | `/chats/group` | Yes | `name`, (optional) `memberIds` | Create group chat |
| GET | `/chats` | Yes | — | List current user’s chats |
| GET | `/chats/:chatId` | Yes | — | Get chat by id |
| PUT | `/chats/:chatId` | Yes | `name` | Update chat (e.g. group name) |
| DELETE | `/chats/:chatId` | Yes | — | Delete chat (creator only) |
| POST | `/chats/:chatId/members` | Yes | `userId` | Add member (admin/creator only) |
| DELETE | `/chats/:chatId/members/:userId` | Yes | — | Remove member (or self) |
| POST | `/chats/:chatId/leave` | Yes | — | Leave chat |

**Special treatment:** 1-1 chat is created **by phone number only**. The backend does not store a “contacts” list; you must have the other user’s phone to create a chat.

---

## Messages

| Method | Path | Auth | Body / Params / Query | Notes |
|--------|------|------|------------------------|-------|
| POST | `/messages` | Yes | `chatId`, `content`, `type` (`text` \| `image` \| `file`) | Send message; content required for `text` |
| GET | `/messages/unread/count` | Yes | (optional) `chatId` query | Unread count; if backend supports per-chat, pass `chatId` |
| GET | `/messages/:chatId` | Yes | Query: `limit`, `cursor` | List messages; cursor-based pagination |
| PUT | `/messages/:messageId` | Yes | `content` | Edit own message |
| DELETE | `/messages/:messageId` | Yes | — | Soft-delete own message |
| POST | `/messages/:messageId/read` | Yes | — | Mark message as read |

**Special treatment — Cursor pagination:** Messages are returned **newest first**. For “load more” (older messages), send query params: `limit` (e.g. 50) and `cursor` with `id` and `createdAt` of the **oldest message** in the current list. Omit `cursor` for the first page.

---

## Files

| Method | Path | Auth | Body / Params | Notes |
|--------|------|------|----------------|-------|
| POST | `/files/upload` | Yes | **Multipart:** `messageId`, `file` | Upload attachment |
| GET | `/files/:fileId` | Yes | — | Get file metadata (id, filename, mimeType, sizeBytes, etc.) |
| GET | `/files/:fileId/download` | Yes | — | Stream the file (use this URL to open or save the file) |
| DELETE | `/files/:fileId` | Yes | — | Delete file (uploader or chat admin/creator) |

**Special treatment — File upload:**

- **Content-Type:** `multipart/form-data` only (not JSON).
- **Form fields:** `messageId` (text), `file` (file). Field name for the file must be `file`.
- **Flow:** Create the message first (e.g. `POST /messages` with `type: 'file'` and optional placeholder content). Use the returned message `id` as `messageId` in the upload request.
- **Limit:** 20 MB per file.
- **GET file:** Returns metadata only. To get the actual file bytes, use **GET `/files/:fileId/download`** (same auth). The download response has `Content-Type` and `Content-Disposition` set so the browser can open or save the file.

---

## Presence

| Method | Path | Auth | Notes |
|--------|------|------|-------|
| POST | `/presence/me/online` | Yes | Set current user online |
| POST | `/presence/me/offline` | Yes | Set current user offline |
| GET | `/presence/online` | Yes | List online users |
| GET | `/presence/:userId/last-seen` | Yes | Get last seen (and online status) for a user |

**Special treatment:** Online/offline is for the **current user only**. Do not allow setting another user’s status. Call **Set Me Online** when the app opens or gains focus, and **Set Me Offline** when the app closes or goes to background. The backend broadcasts presence via Socket.io (see below).

---

## Socket.io

**Special treatment — important.**

- **URL:** Same host and port as the API (e.g. `http://localhost:3000`). No separate path.
- **Auth:** Pass the access token in the handshake:
  - `auth: { token: accessToken }` **or**
  - Query: `?token=accessToken`
- **After connect:** When the user opens a chat screen, emit `join_chat` with the `chatId`. When leaving the chat screen, emit `leave_chat` with the `chatId`.
- **Listen for presence:** Event `user_status`. Payload: `{ userId, online, lastSeen }`. Update your UI when this is received.
- **Future:** The server may emit events to chat rooms (e.g. new message). Event names and payloads to be confirmed when implemented.

---

## Notifications

| Method | Path | Auth | Body / Params | Notes |
|--------|------|------|----------------|-------|
| GET | `/notifications` | Yes | — | List current user’s notifications |
| POST | `/notifications/:id/read` | Yes | — | Mark notification as read |
| DELETE | `/notifications` | Yes | — | Clear all notifications |

**Special treatment:** For push notifications (FCM), register the device token with `POST /users/me/fcm-token`. The backend sends push to stored tokens; handle the payload in your app (e.g. open the relevant chat or message).

---

## Admin

All routes require **admin** role. Non-admins get 403.

| Method | Path | Auth | Body / Params | Notes |
|--------|------|------|----------------|-------|
| GET | `/admin/stats` | Admin | — | System stats |
| POST | `/admin/ban/:userId` | Admin | — | Ban user |
| POST | `/admin/unban/:userId` | Admin | — | Unban user |
| DELETE | `/admin/message/:messageId` | Admin | — | Delete any message |
| POST | `/admin/notifications` | Admin | `title`, `body`, `userIds` | Send notification to users |

---

## Error Format

All errors return JSON:

```json
{ "message": "Error description" }
```

Use status code: 400 (validation/bad request), 401 (unauthorized), 403 (forbidden), 404 (not found), 500 (server error).

---

## Checklist for Frontend

- [ ] Store `accessToken` and `refreshToken` securely (e.g. secure storage / httpOnly cookie if provided).
- [ ] Send token on every request: `Authorization: Bearer <accessToken>` or `x-auth-token`.
- [ ] On 401: call Refresh Token, retry once; if refresh fails, go to login.
- [ ] File upload: use **multipart/form-data** with fields `messageId` and `file` (name `file`).
- [ ] Socket.io: pass token in `auth.token` or query `token`; emit `join_chat` / `leave_chat` with `chatId` when entering/leaving a chat.
- [ ] Presence: call Set Me Online when app opens/focus, Set Me Offline when app closes/background.
- [ ] Message list: use cursor-based pagination (`limit`, `cursor.id`, `cursor.createdAt`) for “load more”.
- [ ] Unread count: if the backend supports per-chat unread, pass `chatId` as query to `GET /messages/unread/count` (confirm with backend).
