import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:chat_user/core/routes/routes_names.dart';
import 'package:chat_user/features/chat/domain/entities/chat_entity.dart';
import 'package:chat_user/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:chat_user/features/chat/presentation/bloc/chat_event.dart';
import 'package:chat_user/features/chat/presentation/bloc/chat_state.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  bool _isSearching = false;
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    context.read<ChatBloc>().add(const ChatEvent.getUserChats());
    _searchController.addListener(
      () => setState(
        () => _searchQuery = _searchController.text.toLowerCase().trim(),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _startSearch() => setState(() => _isSearching = true);

  void _stopSearch() => setState(() {
        _isSearching = false;
        _searchQuery = '';
        _searchController.clear();
      });

  // -------------------------------------------------------------------------
  // Build
  // -------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // System back button closes search bar instead of navigating away.
      canPop: !_isSearching,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _stopSearch();
      },
      child: Scaffold(
        appBar: _isSearching ? _buildSearchBar() : _buildDefaultAppBar(),
        body: BlocConsumer<ChatBloc, ChatState>(
          listener: (context, state) {
            state.maybeWhen(
              // Refresh the full list after any successful mutation.
              chatDeleted: () =>
                  context.read<ChatBloc>().add(const ChatEvent.getUserChats()),
              leftChat: () =>
                  context.read<ChatBloc>().add(const ChatEvent.getUserChats()),
              chatCreated: (_) =>
                  context.read<ChatBloc>().add(const ChatEvent.getUserChats()),
              orElse: () {},
            );
          },
          builder: (context, state) {
            return state.maybeWhen(
              initial: () => _buildEmpty(context),
              loading: () => _buildLoading(),
              chatsLoaded: (chats, isOffline) => Column(
                children: [
                  if (isOffline) _buildOfflineBanner(),
                  Expanded(child: _buildChatsList(context, chats)),
                ],
              ),
              error: (message) => _buildError(context, message),
              orElse: () => _buildLoading(),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showNewChatSheet(context),
          child: const Icon(Icons.add_comment),
        ),
      ),
    );
  }

  // -------------------------------------------------------------------------
  // AppBar variants
  // -------------------------------------------------------------------------

  AppBar _buildDefaultAppBar() {
    return AppBar(
      title: const Text('Chats'),
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.search),
          tooltip: 'Search',
          onPressed: _startSearch,
        ),
      ],
    );
  }

  AppBar _buildSearchBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: _stopSearch,
      ),
      title: TextField(
        controller: _searchController,
        autofocus: true,
        textInputAction: TextInputAction.search,
        decoration: const InputDecoration(
          hintText: 'Search chats…',
          border: InputBorder.none,
        ),
      ),
      elevation: 0,
    );
  }

  // -------------------------------------------------------------------------
  // Builders
  // -------------------------------------------------------------------------

  Widget _buildOfflineBanner() {
    return Container(
      width: double.infinity,
      color: Colors.red.shade700,
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: const Text(
        'No internet — showing cached data',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: 80,
            color: scheme.primary.withValues(alpha: 0.35),
          ),
          const SizedBox(height: 16),
          Text(
            'No chats yet',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Tap + to start a new conversation',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface.withValues(alpha: 0.55),
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildChatsList(BuildContext context, List<ChatEntity> chats) {
    final filtered = _filterChats(chats);

    if (filtered.isEmpty) {
      // Distinguishes "no chats at all" from "no search results".
      return _searchQuery.isEmpty
          ? _buildEmpty(context)
          : _buildSearchEmpty(context);
    }

    return RefreshIndicator(
      // Wait for the next loaded/error state so the indicator hides correctly.
      onRefresh: () async {
        context.read<ChatBloc>().add(const ChatEvent.getUserChats());
        await context.read<ChatBloc>().stream.firstWhere(
              (s) => s.maybeWhen(
                chatsLoaded: (chats, isOffline) => true,
                error: (_) => true,
                orElse: () => false,
              ),
            );
      },
      child: ListView.builder(
        // Always scrollable so RefreshIndicator works even when list is short.
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: filtered.length,
        itemBuilder: (context, index) {
          final chat = filtered[index];
          return _ChatTile(
            chat: chat,
            onTap: () => context.push(
                  RoutesNames.conversation(chat.id),
                  extra: chat,
                ),
            onLongPress: () => _showChatOptionsSheet(context, chat),
          );
        },
      ),
    );
  }

  Widget _buildSearchEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            'No results for "$_searchQuery"',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text(message),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () =>
                context.read<ChatBloc>().add(const ChatEvent.getUserChats()),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Filtering
  // -------------------------------------------------------------------------

  List<ChatEntity> _filterChats(List<ChatEntity> chats) {
    if (_searchQuery.isEmpty) return chats;
    return chats
        .where((c) => (c.name ?? '').toLowerCase().contains(_searchQuery))
        .toList();
  }

  // -------------------------------------------------------------------------
  // Dialogs / sheets
  // -------------------------------------------------------------------------

  /// Bottom sheet that lets the user pick between a 1-1 chat and a group chat.
  void _showNewChatSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('New Chat'),
              subtitle: const Text('Start a conversation by phone number'),
              onTap: () {
                Navigator.pop(sheetContext);
                _showCreateChatDialog(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.group_outlined),
              title: const Text('New Group'),
              subtitle: const Text('Create a group conversation'),
              onTap: () {
                Navigator.pop(sheetContext);
                _showCreateGroupChatDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showCreateChatDialog(BuildContext context) {
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('New Chat'),
        content: TextField(
          controller: phoneController,
          decoration: const InputDecoration(
            hintText: 'Enter phone number',
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.phone,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final phone = phoneController.text.trim();
              if (phone.isNotEmpty) {
                context.read<ChatBloc>().add(
                      ChatEvent.createChat(otherUserPhone: phone),
                    );
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Start Chat'),
          ),
        ],
      ),
    );
  }

  void _showCreateGroupChatDialog(BuildContext context) {
    final nameController = TextEditingController();
    final memberIdsController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('New Group'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: 'Group name',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
              autofocus: true,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: memberIdsController,
              decoration: const InputDecoration(
                hintText: 'Member IDs (comma-separated, optional)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = nameController.text.trim();
              if (name.isEmpty) return;
              final memberIds = memberIdsController.text
                  .split(',')
                  .map((s) => s.trim())
                  .where((s) => s.isNotEmpty)
                  .toList();
              context.read<ChatBloc>().add(
                    ChatEvent.createGroupChat(
                      name: name,
                      memberIds: memberIds,
                    ),
                  );
              Navigator.pop(dialogContext);
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  /// Long-press options sheet — "Leave Chat" is only shown for group chats.
  void _showChatOptionsSheet(BuildContext context, ChatEntity chat) {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Chat Info'),
              onTap: () {
                Navigator.pop(sheetContext);
                context.push(RoutesNames.chatInfo(chat.id), extra: chat);
              },
            ),
            if (chat.isGroup)
              ListTile(
                leading: const Icon(Icons.exit_to_app),
                title: const Text('Leave Chat'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  context.read<ChatBloc>().add(
                        ChatEvent.leaveChat(chatId: chat.id),
                      );
                },
              ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.red),
              title: const Text(
                'Delete Chat',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                Navigator.pop(sheetContext);
                context.read<ChatBloc>().add(
                      ChatEvent.deleteChat(chatId: chat.id),
                    );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private tile widget — avatar + long-press
// ---------------------------------------------------------------------------

class _ChatTile extends StatelessWidget {
  const _ChatTile({
    required this.chat,
    required this.onTap,
    required this.onLongPress,
  });

  final ChatEntity chat;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final displayName = chat.name?.isNotEmpty == true
        ? chat.name!
        : (chat.isGroup ? 'Group Chat' : 'Chat');
    final initial = displayName[0].toUpperCase();
    final hasUnread = chat.unreadCount > 0;
    final lm = chat.lastMessage;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: _avatarColor(chat.id),
        child: Text(
          initial,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: Text(
        displayName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        lm != null ? _messagePreview(lm.type, lm.content) : 'No messages yet',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: hasUnread
                  ? Theme.of(context).colorScheme.onSurface
                  : null,
              fontWeight: hasUnread ? FontWeight.w500 : null,
            ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (lm?.createdAt != null)
            Text(
              _formatTime(lm!.createdAt!),
              style: TextStyle(
                fontSize: 11,
                color: hasUnread
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          if (hasUnread) ...[
            const SizedBox(height: 4),
            Container(
              constraints: const BoxConstraints(minWidth: 20),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                chat.unreadCount > 99 ? '99+' : '${chat.unreadCount}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
      onTap: onTap,
      onLongPress: onLongPress,
    );
  }

  String _messagePreview(String type, String content) {
    switch (type) {
      case 'image':
        return '📷 Photo';
      case 'video':
        return '🎥 Video';
      case 'audio':
        return '🎵 Audio';
      case 'file':
        return '📎 File';
      default:
        return content;
    }
  }

  String _formatTime(String iso) {
    final dt = DateTime.tryParse(iso)?.toLocal();
    if (dt == null) return '';
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final msgDay = DateTime(dt.year, dt.month, dt.day);
    if (msgDay == today) {
      return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    }
    if (msgDay == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    }
    return '${dt.day}/${dt.month}/${dt.year}';
  }

  /// Deterministic color from chat ID — same chat always gets the same color.
  Color _avatarColor(String id) {
    const palette = [
      Color(0xFF1A73E8),
      Color(0xFF0F9D58),
      Color(0xFFDB4437),
      Color(0xFF673AB7),
      Color(0xFF00897B),
      Color(0xFFE91E63),
      Color(0xFF607D8B),
      Color(0xFFF57C00),
    ];
    final hash = id.codeUnits.fold(0, (sum, unit) => sum + unit);
    return palette[hash % palette.length];
  }
}
