import 'package:chat_user/core/di/injection_container.dart' as di;
import 'package:chat_user/core/services/auth_service.dart';
import 'package:chat_user/features/chat/domain/entities/chat_entity.dart';
import 'package:chat_user/features/chat/domain/entities/chat_member.dart';
import 'package:chat_user/features/chat/domain/repositories/chat_repository.dart';
import 'package:chat_user/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:chat_user/features/chat/presentation/bloc/chat_event.dart';
import 'package:chat_user/features/chat/presentation/bloc/chat_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatInfoPage extends StatefulWidget {
  final ChatEntity chat;

  const ChatInfoPage({super.key, required this.chat});

  @override
  State<ChatInfoPage> createState() => _ChatInfoPageState();
}

class _ChatInfoPageState extends State<ChatInfoPage> {
  late ChatEntity _chat;
  String _currentUserId = '';
  String? _pendingRemoveUserId;

  @override
  void initState() {
    super.initState();
    _chat = widget.chat;
    _loadCurrentUser();
    _fetchMembers();
  }

  Future<void> _fetchMembers() async {
    try {
      // Fetch directly from the repository — bypasses ChatBloc so the shared
      // chatsLoaded state is never overwritten.
      final updated = await di.sl<ChatRepository>().getChatById(_chat.id);
      if (mounted) setState(() => _chat = updated);
    } catch (_) {}
  }

  Future<void> _loadCurrentUser() async {
    final user = await di.sl<AuthService>().getCurrentUser();
    if (mounted) setState(() => _currentUserId = user?.id ?? '');
  }

  bool get _isCreator =>
      _currentUserId.isNotEmpty && _currentUserId == _chat.createdBy;

  // ---------------------------------------------------------------------------
  // Actions
  // ---------------------------------------------------------------------------

  void _showAddMemberDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add member'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'User ID',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final userId = controller.text.trim();
              if (userId.isNotEmpty) {
                context.read<ChatBloc>().add(
                      ChatEvent.addMemberToChat(
                        chatId: _chat.id,
                        userId: userId,
                      ),
                    );
              }
              Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _confirmRemoveMember(ChatMember member) {
    final isSelf = member.userId == _currentUserId;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove member'),
        content: Text(
          'Remove ${isSelf ? 'yourself' : member.username} from this group?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              _pendingRemoveUserId = member.userId;
              context.read<ChatBloc>().add(
                    ChatEvent.removeMemberFromChat(
                      chatId: _chat.id,
                      userId: member.userId,
                    ),
                  );
              Navigator.pop(ctx);
            },
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  void _showEditNameDialog() {
    final controller = TextEditingController(text: _chat.name ?? '');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit group name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty && name != _chat.name) {
                context.read<ChatBloc>().add(
                      ChatEvent.updateChatInfo(
                        chatId: _chat.id,
                        name: name,
                      ),
                    );
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  String _formatDate(String? iso) {
    if (iso == null) return '—';
    final dt = DateTime.tryParse(iso)?.toLocal();
    if (dt == null) return '—';
    return '${dt.day}/${dt.month}/${dt.year} at '
        '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }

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
    final hash = id.codeUnits.fold(0, (s, u) => s + u);
    return palette[hash % palette.length];
  }

  String _roleLabel(String role) {
    switch (role) {
      case 'creator':
        return 'Creator';
      case 'admin':
        return 'Admin';
      default:
        return 'Member';
    }
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChatBloc, ChatState>(
      listener: (context, state) {
        state.maybeWhen(
          chatUpdated: (chat) {
            setState(() => _chat = chat);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Group name updated')),
            );
          },
          memberAdded: (chat) {
            setState(() => _chat = chat);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Member added')),
            );
          },
          memberRemoved: () {
            final removed = _pendingRemoveUserId;
            _pendingRemoveUserId = null;
            if (removed != null) {
              setState(() {
                _chat = _chat.copyWith(
                  members: _chat.members
                      .where((m) => m.userId != removed)
                      .toList(),
                );
              });
            }
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Member removed')),
            );
          },
          leftChat: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
          error: (msg) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(msg)),
            );
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Chat Info'),
          actions: [
            if (_chat.isGroup && _isCreator)
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: 'Edit name',
                onPressed: _showEditNameDialog,
              ),
          ],
        ),
        body: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final displayName = _chat.isGroup
        ? (_chat.name?.isNotEmpty == true ? _chat.name! : 'Group Chat')
        : 'Direct Message';
    final initial = displayName[0].toUpperCase();

    return ListView(
      children: [
        // ── Header ───────────────────────────────────────────────────────────
        Container(
          padding: const EdgeInsets.symmetric(vertical: 32),
          color: scheme.surfaceContainerHighest.withValues(alpha: 0.4),
          child: Column(
            children: [
              CircleAvatar(
                radius: 42,
                backgroundColor: _avatarColor(_chat.id),
                child: Text(
                  initial,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                displayName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                _chat.isGroup ? 'Group' : 'Direct message',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.onSurface.withValues(alpha: 0.55),
                    ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // ── Info tiles ────────────────────────────────────────────────────────
        _InfoTile(
          icon: Icons.tag,
          label: 'Chat ID',
          value: _chat.id,
        ),
        _InfoTile(
          icon: Icons.calendar_today_outlined,
          label: 'Created on',
          value: _formatDate(_chat.createdAt),
        ),
        if (_chat.isGroup)
          _InfoTile(
            icon: Icons.person_outline,
            label: 'Created by',
            value: _isCreator ? 'You' : 'User ${_chat.createdBy}',
          ),
        if (!_chat.isGroup && _chat.otherUserId != null)
          _InfoTile(
            icon: Icons.person_outline,
            label: 'Other participant',
            value: 'User ${_chat.otherUserId}',
          ),

        // ── Members section (group only) ──────────────────────────────────
        if (_chat.isGroup) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Text(
                  'Members (${_chat.members.length})',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const Spacer(),
                if (_isCreator)
                  TextButton.icon(
                    onPressed: _showAddMemberDialog,
                    icon: const Icon(Icons.person_add_outlined, size: 18),
                    label: const Text('Add'),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          if (_chat.members.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            )
          else
            ..._chat.members.map((member) {
              final isSelf = member.userId == _currentUserId;
              final canRemove = _isCreator && !isSelf ||
                  isSelf && member.role != 'creator';
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: _avatarColor(member.userId),
                  child: Text(
                    member.username.isNotEmpty
                        ? member.username[0].toUpperCase()
                        : '?',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(
                  isSelf ? '${member.username} (You)' : member.username,
                  style: isSelf
                      ? const TextStyle(fontWeight: FontWeight.w600)
                      : null,
                ),
                subtitle: Text(
                  _roleLabel(member.role),
                  style: TextStyle(
                    color: member.role == 'creator'
                        ? scheme.primary
                        : scheme.onSurface.withValues(alpha: 0.55),
                    fontSize: 12,
                  ),
                ),
                trailing: canRemove
                    ? IconButton(
                        icon: const Icon(Icons.remove_circle_outline,
                            color: Colors.red),
                        tooltip: 'Remove',
                        onPressed: () => _confirmRemoveMember(member),
                      )
                    : null,
              );
            }),
          const Divider(height: 1),
        ],

        // ── Leave chat (group non-creator) ────────────────────────────────
        if (_chat.isGroup && !_isCreator) ...[
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.exit_to_app, color: Colors.red),
            title: const Text(
              'Leave group',
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Leave group'),
                  content:
                      const Text('Are you sure you want to leave this group?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        context.read<ChatBloc>().add(
                              ChatEvent.leaveChat(chatId: _chat.id),
                            );
                        Navigator.pop(ctx);
                      },
                      child: const Text('Leave'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ],
    );
  }
}

// =============================================================================
// Info tile
// =============================================================================

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(icon, color: scheme.primary),
      title: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.55),
            ),
      ),
      subtitle: Text(
        value,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
