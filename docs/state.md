
Here’s how message read state works in your current backend and how it behaves by default.

---

### How message state is managed

1. **`messages` table**  
   Messages have no read/unread column. They only have: id, chat_id, sender_id, content, type, created_at, edited_at, deleted_at.

2. **`message_reads` table**  
   Read state is stored here:
   - One row per (message_id, user_id) with a `read_at` timestamp.
   - **Unread** for a user = no row in `message_reads` for that (message, user).
   - **Read** for a user = row exists (optionally with `read_at`).

3. **When a message is created**  
   `createMessageService` only inserts into `messages`. It does **not** insert into `message_reads`. So for every recipient (everyone except the sender), the message starts with no read record.

4. **When a message becomes “read”**  
   Only when the client calls **POST /api/messages/:messageId/read** (which uses `markMessageRead`). That does an upsert into `message_reads` for (messageId, current user). Nothing else in the backend marks messages as read.

So in the current implementation, **all messages (that you didn’t send) are effectively unread until the user (or client) explicitly marks them read** via that endpoint. There is no automatic “mark as read” when opening a chat or when fetching messages.

---

### Summary

| Question | Answer |
|----------|--------|
| How is message read state managed? | Via the **message_reads** table: presence of a (message_id, user_id) row means “read” for that user; absence means “unread”. |
| Are all messages unread until changed? | **Yes.** New messages have no row in `message_reads` for recipients, so they stay unread until the client calls `POST /messages/:messageId/read` (or you add other logic that inserts into `message_reads`). |
| Does the message list API expose read status? | **No.** `getMessagesByChat` returns only message fields; it does not join with `message_reads` or return a `read`/`readAt` flag per message. Only **GET /api/messages/unread/count?chatId=…** (or equivalent) gives an unread count for the chat per user. |

So: **state is “unread until explicitly marked read”;** the only thing that changes it today is the mark-as-read endpoint. If you want “mark as read when opening the chat” or “read” on each message in the list, you’d add that behavior (e.g. bulk mark-as-read when opening chat and/or include read status in the messages response).