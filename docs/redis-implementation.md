That's the key clue. The fact that it works on localhost but not hosted, while new_message works on both, points to one very specific cause:

Multiple server instances (PM2 cluster / load balancer)

Here's why:

new_message → emitted to chat:{chatId} room → works because the socket that called join_chat is on the same instance that processes the send
unread_count_update / message_status_update → emitted to user:{userId} room → that room only exists on the instance where the socket originally connected, which may be a different instance than the one handling the HTTP request
On localhost you have 1 process → both events share the same io object → everything works. On hosted with 2+ processes, emitToUser on Instance 2 can't find a socket that's connected to Instance 1.

Quick test to confirm: restart your hosted server with exactly 1 process (e.g., pm2 start app.js --instances 1 or equivalent). If it starts working, this is the cause.

The real fix is to add @socket.io/redis-adapter so all instances share room state:


// server setup
import { createAdapter } from '@socket.io/redis-adapter';
import { createClient } from 'redis';

const pubClient = createClient({ url: process.env.REDIS_URL });
const subClient = pubClient.duplicate();
await Promise.all([pubClient.connect(), subClient.connect()]);
io.adapter(createAdapter(pubClient, subClient));
If you don't want to add Redis, the simpler solution is to ensure the server always runs as a single process (no cluster mode). Can you confirm how your server is currently deployed?