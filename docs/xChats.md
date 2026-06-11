app.use('/api/chats', chatRoutes);
router.post('/', auth, createChat);
router.post('/group', auth, createGroupChat);

router.get('/', auth, getUserChats);
router.get('/:chatId', auth, getChatById);

router.put('/:chatId', auth, updateChatInfo);
router.delete('/:chatId', auth, deleteChat);

router.post('/:chatId/members', auth, addMemberToChat);
router.delete('/:chatId/members/:userId', auth, removeMemberFromChat);

router.post('/:chatId/leave', auth, leaveChat);

Controller : 
import {
    createChatService,
    createGroupChatService,
    getChatByIdService,
    getUserChatsService,
    addMemberToChatService,
    removeMemberFromChatService,
    leaveChatService,
    updateChatInfoService,
    deleteChatService,
} from '../services/chat.service.js';

export async function createChat(req, res, next) {
    try {
        const result = await createChatService(req.body, req.user._id);
        res.status(201).send(result);
    } catch (error) {
        next(error);
    }
}

export async function createGroupChat(req, res, next) {
    try {
        const result = await createGroupChatService(req.body, req.user._id);
        res.status(201).send(result);
    } catch (error) {
        next(error);
    }
}

export async function getChatById(req, res, next) {
    try {
        const result = await getChatByIdService(req.params.chatId, req.user._id);
        res.status(200).send(result);
    } catch (error) {
        next(error);
    }
}

export async function getUserChats(req, res, next) {
    try {
        const result = await getUserChatsService(req.user._id);
        res.status(200).send(result);
    } catch (error) {
        next(error);
    }
}

export async function addMemberToChat(req, res, next) {
    try {
        const result = await addMemberToChatService(req.params.chatId, req.body.userId, req.user._id);
        res.status(200).send(result);
    } catch (error) {
        next(error);
    }
}

export async function removeMemberFromChat(req, res, next) {
    try {
        const result = await removeMemberFromChatService(req.params.chatId, req.params.userId, req.user._id);
        res.status(200).send(result);
    } catch (error) {
        next(error);
    }
}

export async function leaveChat(req, res, next) {
    try {
        const result = await leaveChatService(req.params.chatId, req.user._id);
        res.status(200).send(result);
    } catch (error) {
        next(error);
    }
}

export async function updateChatInfo(req, res, next) {
    try {
        const result = await updateChatInfoService(req.params.chatId, req.body, req.user._id);
        res.status(200).send(result);
    } catch (error) {
        next(error);
    }
}

export async function deleteChat(req, res, next) {
    try {
        const result = await deleteChatService(req.params.chatId, req.user._id);
        res.status(200).send(result);
    } catch (error) {
        next(error);
    }
}


Services : 
import pool from '../database/pool.js';
import * as chatQueries from '../database/queries/chats.js';
import * as chatMemberQueries from '../database/queries/chat_members.js';
import * as userQueries from '../database/queries/users.js';
import { validateCreateChat, validateCreateGroupChat } from '../validators/chat.validator.js';
import { ServiceError } from '../utils/service.error.js';

/** Ensure user is a member of the chat; throw 403 if not. */
export async function validateChatAccess(chatId, userId) {
    const member = await chatMemberQueries.getChatMember(pool, chatId, userId);
    if (!member) throw new ServiceError('You do not have access to this chat', 403);
    return member;
}

/**
 * Create a 1-1 direct chat by the other user's phone number.
 * Prevents duplicates — same as WhatsApp (one conversation per pair).
 * Wrapped in a transaction so no orphaned chat rows on failure.
 */
export async function createChatService(data, creatorId) {
    const { error } = validateCreateChat(data);
    if (error) throw new ServiceError(error, 400);

    const phone = (data.otherUserPhone ?? '').toString().trim();
    const otherUser = await userQueries.getUserByPhone(pool, phone);
    if (!otherUser) throw new ServiceError('No user found with this phone number', 404);
    if (String(otherUser.id) === String(creatorId)) throw new ServiceError('Cannot create a chat with yourself', 400);

    // Prevent duplicate 1-1 chats (WhatsApp behaviour)
    const existing = await chatQueries.findDirectChat(pool, creatorId, otherUser.id);
    if (existing) throw new ServiceError('A direct chat with this user already exists', 400);

    const client = await pool.connect();
    try {
        await client.query('BEGIN');
        const chat = await chatQueries.createChat(client, { name: null, isGroup: false, createdBy: creatorId });
        await chatMemberQueries.createChatMember(client, { chatId: chat.id, userId: creatorId, role: 'creator' });
        await chatMemberQueries.createChatMember(client, { chatId: chat.id, userId: otherUser.id, role: 'member' });
        await client.query('COMMIT');
        return chatQueries.getChatById(pool, chat.id, creatorId);
    } catch (err) {
        await client.query('ROLLBACK');
        throw err;
    } finally {
        client.release();
    }
}

/**
 * Create a group chat. Body: { name (required), memberIds (optional array) }.
 * Validates that all provided memberIds exist before creating anything.
 * Wrapped in a transaction — either the full group is created or nothing is.
 */
export async function createGroupChatService(data, creatorId) {
    const { error } = validateCreateGroupChat(data);
    if (error) throw new ServiceError(error, 400);

    const name = (data?.name ?? '').toString().trim();

    // Parse, deduplicate, and exclude the creator (added separately as 'creator')
    const rawIds = Array.isArray(data?.memberIds) ? data.memberIds : [];
    const memberIds = [
        ...new Set(
            rawIds
                .map((id) => (typeof id === 'number' ? id : parseInt(id, 10)))
                .filter((uid) => !Number.isNaN(uid) && String(uid) !== String(creatorId))
        ),
    ];

    // Validate all memberIds exist in one query before touching the DB
    if (memberIds.length > 0) {
        const { rows } = await pool.query(
            `SELECT id FROM users WHERE id = ANY($1::bigint[])`,
            [memberIds]
        );
        if (rows.length !== memberIds.length) {
            throw new ServiceError('One or more member IDs do not exist', 400);
        }
    }

    const client = await pool.connect();
    try {
        await client.query('BEGIN');
        const chat = await chatQueries.createChat(client, { name: name || 'Group', isGroup: true, createdBy: creatorId });
        await chatMemberQueries.createChatMember(client, { chatId: chat.id, userId: creatorId, role: 'creator' });
        for (const uid of memberIds) {
            await chatMemberQueries.createChatMember(client, { chatId: chat.id, userId: uid, role: 'member' });
        }
        await client.query('COMMIT');
        return chatQueries.getChatById(pool, chat.id);
    } catch (err) {
        await client.query('ROLLBACK');
        throw err;
    } finally {
        client.release();
    }
}

export async function getChatByIdService(chatId, userId) {
    const chatIdInt = parseInt(chatId, 10);
    const userIdInt = parseInt(userId, 10);
    await validateChatAccess(chatIdInt, userIdInt);
    const chat = await chatQueries.getChatById(pool, chatIdInt, userIdInt);
    if (!chat) throw new ServiceError('Chat not found', 404);
    return chat;
}

export async function getUserChatsService(userId) {
    return chatQueries.getUserChats(pool, parseInt(userId, 10));  // ensure it's a number
}

export async function addMemberToChatService(chatId, userIdToAdd, requesterId) {
    const requester = await validateChatAccess(chatId, requesterId);
    if (requester.role !== 'admin' && requester.role !== 'creator') {
        throw new ServiceError('Only admins or the creator can add members', 403);
    }
    const user = await userQueries.getUserById(pool, userIdToAdd);
    if (!user) throw new ServiceError('User not found', 404);
    const existing = await chatMemberQueries.getChatMember(pool, chatId, userIdToAdd);
    if (existing) throw new ServiceError('User is already a member', 400);
    await chatMemberQueries.createChatMember(pool, { chatId, userId: userIdToAdd, role: 'member' });
    return chatQueries.getChatById(pool, chatId);
}

export async function removeMemberFromChatService(chatId, userIdToRemove, requesterId) {
    const requester = await validateChatAccess(chatId, requesterId);
    const targetId = typeof userIdToRemove === 'number' ? userIdToRemove : parseInt(userIdToRemove, 10);
    if (Number.isNaN(targetId)) throw new ServiceError('Invalid member id', 400);

    const isSelf = String(targetId) === String(requesterId);
    const canRemove = isSelf || requester.role === 'admin' || requester.role === 'creator';
    if (!canRemove) throw new ServiceError('You can only remove yourself or be removed by an admin/creator', 403);

    const removed = await chatMemberQueries.removeMemberFromChat(pool, chatId, targetId);
    if (!removed) throw new ServiceError('Member not found in chat', 404);
    return { success: true };
}

export async function leaveChatService(chatId, userId) {
    await validateChatAccess(chatId, userId);
    const left = await chatMemberQueries.leaveChat(pool, chatId, userId);
    if (!left) throw new ServiceError('Could not leave chat', 400);
    return { success: true };
}

export async function updateChatInfoService(chatId, data, userId) {
    const member = await validateChatAccess(chatId, userId);
    if (member.role !== 'admin' && member.role !== 'creator') {
        throw new ServiceError('Only admins or the creator can update chat info', 403);
    }
    const updated = await chatQueries.updateChatInfo(pool, chatId, data);
    return updated ?? chatQueries.getChatById(pool, chatId);
}

export async function deleteChatService(chatId, userId) {
    const member = await validateChatAccess(chatId, userId);
    if (member.role !== 'creator') throw new ServiceError('Only the chat creator can delete the chat', 403);
    const deleted = await chatQueries.deleteChat(pool, chatId);
    if (!deleted) throw new ServiceError('Chat not found', 404);
    return { success: true };
}

chats query : 
/**
 * Chat queries. All functions take (pool, ...args).
 */
import { rowToCamel } from '../helpers.js';

/** Get chat by id. Returns null if not found. Pass userId to include otherUserId for 1-1 chats. */
export async function getChatById(pool, chatId, userId = null) {
    const result = await pool.query(
        `SELECT c.id, c.name, c.is_group, c.created_by, c.created_at, c.updated_at,
                CASE WHEN NOT c.is_group AND $2::int IS NOT NULL THEN (
                    SELECT cm.user_id FROM chat_members cm
                    WHERE cm.chat_id = c.id AND cm.user_id != $2::int
                    LIMIT 1
                ) END AS other_user_id
         FROM chats c WHERE c.id = $1`,
        [chatId, userId]
    );
    return result.rows[0] ? rowToCamel(result.rows[0]) : null;
}

/** Create a chat. Caller should then add creator to chat_members with role 'creator'. */
export async function createChat(pool, { name, isGroup, createdBy }) {
    const result = await pool.query(
        `INSERT INTO chats (name, is_group, created_by)
         VALUES ($1, $2, $3)
         RETURNING id, name, is_group, created_by, created_at, updated_at`,
        [name || null, isGroup ?? false, createdBy]
    );
    return rowToCamel(result.rows[0]);
}

/**
 * Get all chats for a user (via chat_members).
 * Includes lastMessage preview and unreadCount — WhatsApp-style chat list.
 * Ordered by last message activity (most recent first).
 */
export async function getUserChats(pool, userId) {
    const result = await pool.query(
        `SELECT
            c.id, c.is_group, c.created_by, c.created_at, c.updated_at,
            CASE
                WHEN NOT c.is_group THEN u_other.username
                ELSE c.name
            END AS name,
            other_cm.user_id   AS other_user_id,
            u_other.avatar     AS other_user_avatar,
            lm.id              AS last_message_id,
            lm.content         AS last_message_content,
            lm.type            AS last_message_type,
            lm.sender_id       AS last_message_sender_id,
            lm.created_at      AS last_message_created_at,
            (
                SELECT COUNT(m.id)::int
                FROM messages m
                LEFT JOIN message_reads mr ON mr.message_id = m.id AND mr.user_id = $1
                WHERE m.chat_id = c.id AND m.deleted_at IS NULL AND m.sender_id != $1 AND mr.id IS NULL
            ) AS unread_count
         FROM chats c
         INNER JOIN chat_members cm ON cm.chat_id = c.id AND cm.user_id = $1
         LEFT JOIN LATERAL (
             SELECT cm2.user_id
             FROM chat_members cm2
             WHERE cm2.chat_id = c.id AND cm2.user_id != $1
             LIMIT 1
         ) other_cm ON NOT c.is_group
         LEFT JOIN users u_other ON u_other.id = other_cm.user_id
         LEFT JOIN LATERAL (
             SELECT id, content, type, sender_id, created_at
             FROM messages
             WHERE chat_id = c.id AND deleted_at IS NULL
             ORDER BY created_at DESC, id DESC
             LIMIT 1
         ) lm ON true
         ORDER BY COALESCE(lm.created_at, c.created_at) DESC`,
        [userId]
    );

    return result.rows.map((row) => {
        const camel = rowToCamel(row);
        const lastMessage = camel.lastMessageId
            ? {
                  id: camel.lastMessageId,
                  content: camel.lastMessageContent,
                  type: camel.lastMessageType,
                  senderId: camel.lastMessageSenderId,
                  createdAt: camel.lastMessageCreatedAt,
              }
            : null;
        delete camel.lastMessageId;
        delete camel.lastMessageContent;
        delete camel.lastMessageType;
        delete camel.lastMessageSenderId;
        delete camel.lastMessageCreatedAt;
        return {
            ...camel,
            lastMessage,
            unreadCount: camel.unreadCount ?? 0,
            otherUserId: camel.otherUserId ?? null,
            otherUserAvatar: camel.otherUserAvatar ?? null,
        };
    });
}

/** Update chat name and other info. */
export async function updateChatInfo(pool, chatId, updates) {
    const allowed = ['name'];
    const setClauses = [];
    const values = [];
    let i = 1;
    for (const [key, value] of Object.entries(updates)) {
        if (allowed.includes(key) && value !== undefined) {
            setClauses.push(`${key} = $${i}`);
            values.push(value);
            i += 1;
        }
    }
    if (setClauses.length === 0) return getChatById(pool, chatId);
    setClauses.push('updated_at = NOW()');
    values.push(chatId);
    const result = await pool.query(
        `UPDATE chats SET ${setClauses.join(', ')} WHERE id = $${i}
         RETURNING id, name, is_group, created_by, created_at, updated_at`,
        values
    );
    return result.rows[0] ? rowToCamel(result.rows[0]) : null;
}

/**
 * Find an existing 1-1 chat between two users.
 * Used to prevent duplicate direct chats (same as WhatsApp — one chat per pair).
 * Returns the chat row or null.
 */
export async function findDirectChat(pool, userId1, userId2) {
    const result = await pool.query(
        `SELECT c.id FROM chats c
         INNER JOIN chat_members a ON a.chat_id = c.id AND a.user_id = $1
         INNER JOIN chat_members b ON b.chat_id = c.id AND b.user_id = $2
         WHERE NOT c.is_group
         LIMIT 1`,
        [userId1, userId2]
    );
    return result.rows[0] ?? null;
}

/** Delete a chat (cascades to chat_members, messages, etc.). Returns true if deleted. */
export async function deleteChat(pool, chatId) {
    const result = await pool.query(`DELETE FROM chats WHERE id = $1`, [chatId]);
    return (result.rowCount ?? 0) > 0;
}


chat_members query. :
/**
 * Chat member queries. All functions take (pool, ...args).
 * Per-chat roles: member, admin, creator.
 */
import { rowToCamel, rowsToCamel } from '../helpers.js';

/** Get membership row for a user in a chat. Returns null if not a member. */
export async function getChatMember(pool, chatId, userId) {
    const result = await pool.query(
        `SELECT id, chat_id, user_id, role, joined_at
         FROM chat_members WHERE chat_id = $1 AND user_id = $2`,
        [chatId, userId]
    );
    return result.rows[0] ? rowToCamel(result.rows[0]) : null;
}

/** Add a member to a chat with the given role (member, admin, creator). */
export async function createChatMember(pool, { chatId, userId, role = 'member' }) {
    const result = await pool.query(
        `INSERT INTO chat_members (chat_id, user_id, role)
         VALUES ($1, $2, $3)
         RETURNING id, chat_id, user_id, role, joined_at`,
        [chatId, userId, role]
    );
    return rowToCamel(result.rows[0]);
}

/** Remove a member from a chat (by another member or self). Returns true if removed. */
export async function removeMemberFromChat(pool, chatId, userId) {
    const result = await pool.query(
        `DELETE FROM chat_members WHERE chat_id = $1 AND user_id = $2`,
        [chatId, userId]
    );
    return (result.rowCount ?? 0) > 0;
}

/** Leave a chat (same as removeMemberFromChat for the current user). Returns true if left. */
export async function leaveChat(pool, chatId, userId) {
    return removeMemberFromChat(pool, chatId, userId);
}

/** List all members of a chat (for admin/list). */
export async function getChatMembersByChatId(pool, chatId) {
    const result = await pool.query(
        `SELECT id, chat_id, user_id, role, joined_at
         FROM chat_members WHERE chat_id = $1 ORDER BY joined_at ASC`,
        [chatId]
    );
    return rowsToCamel(result.rows);
}


Response for getChats : 
{
  "id": 5,
  "name": "Alice",           // for 1-1: the other user's username; for group: the group name
  "isGroup": false,
  "createdBy": 1,
  "createdAt": "...",
  "updatedAt": "...",
  "otherUserId": 2,          // only for 1-1 chats
  "otherUserAvatar": "...",  // only for 1-1 chats
  "unreadCount": 3,          // number of unread messages
  "lastMessage": {           // null if no messages yet
    "id": 99,
    "content": "hey!",
    "type": "text",
    "senderId": 2,
    "createdAt": "..."
  }
}
