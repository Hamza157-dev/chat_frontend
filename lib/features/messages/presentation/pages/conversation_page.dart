import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:chat_user/core/routes/routes_names.dart';
import 'package:chat_user/features/chat/domain/entities/chat_entity.dart';
import 'package:chat_user/features/messages/domain/entities/message_entity.dart';
import 'package:chat_user/features/messages/presentation/bloc/conversation_bloc.dart';
import 'package:chat_user/features/messages/presentation/bloc/conversation_event.dart';
import 'package:chat_user/features/messages/presentation/bloc/conversation_state.dart';

class ConversationPage extends StatefulWidget {
  final String chatId;
  final String chatName;
  final bool isGroup;
  final ChatEntity? chat;

  const ConversationPage({
    super.key,
    required this.chatId,
    required this.chatName,
    required this.isGroup,
    this.chat,
  });

  @override
  State<ConversationPage> createState() => _ConversationPageState();
}

class _ConversationPageState extends State<ConversationPage> {
  final _inputController = TextEditingController();
  final _scrollController = ScrollController();
  MessageEntity? _replyTo;
  bool _isRequestingMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // Load more when scrolled to the very top (visually = oldest messages).
  void _onScroll() {
    if (_isRequestingMore) return;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _isRequestingMore = true;
      context
          .read<ConversationBloc>()
          .add(const ConversationEvent.loadMoreMessages());
      Future.delayed(const Duration(seconds: 1),
          () => _isRequestingMore = false);
    }
  }

  void _sendMessage() {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;

    context.read<ConversationBloc>().add(
          ConversationEvent.sendMessage(
            content: text,
            replyToId: _replyTo?.id,
          ),
        );

    _inputController.clear();
    setState(() => _replyTo = null);

    // Snap to bottom after send.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _setReply(MessageEntity message) {
    HapticFeedback.lightImpact();
    setState(() => _replyTo = message);
  }

  void _clearReply() => setState(() => _replyTo = null);

  Future<void> _pickAndSendImage() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image != null && mounted) {
      context.read<ConversationBloc>().add(
        ConversationEvent.sendImage(
          filePath: image.path,
          replyToId: _replyTo?.id,
        ),
      );
      setState(() => _replyTo = null);
    }
  }

  String _formatLastSeen(DateTime dt) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(dt.year, dt.month, dt.day);
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    if (d == today) return 'today at $h:$m';
    if (d == today.subtract(const Duration(days: 1))) return 'yesterday at $h:$m';
    return '${dt.day}/${dt.month}/${dt.year}';
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BlocBuilder<ConversationBloc, ConversationState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (msg) => _buildError(msg),
            loaded: (messages, chatId, currentUserId, isLoadingMore, hasMore,
                isOffline, isOtherOnline, otherLastSeen) {
              return Column(
                children: [
                  if (isOffline)
                    Container(
                      width: double.infinity,
                      color: Colors.red.shade700,
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: const Text(
                        'No internet — showing cached data',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  Expanded(
                    child: _buildMessagesList(
                      messages: messages,
                      currentUserId: currentUserId,
                      isLoadingMore: isLoadingMore,
                    ),
                  ),
                  IgnorePointer(
                    ignoring: isOffline,
                    child: AnimatedOpacity(
                      opacity: isOffline ? 0.4 : 1.0,
                      duration: const Duration(milliseconds: 200),
                      child: _buildInputBar(),
                    ),
                  ),
                ],
              );
            },
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // AppBar
  // ---------------------------------------------------------------------------

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: const BackButton(),
      titleSpacing: 0,
      title: BlocBuilder<ConversationBloc, ConversationState>(
        buildWhen: (prev, curr) =>
            curr is ConversationLoaded &&
            (prev is! ConversationLoaded ||
                prev.isOtherOnline != curr.isOtherOnline ||
                prev.otherLastSeen != curr.otherLastSeen),
        builder: (context, state) {
          final loaded = state is ConversationLoaded ? state : null;
          return Row(
            children: [
              _buildAvatar(),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.chatName,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  if (loaded != null && !widget.isGroup) ...[
                    if (loaded.isOtherOnline)
                      const Text(
                        'Online',
                        style: TextStyle(
                            fontSize: 12, color: Color(0xFF4CAF50)),
                      )
                    else if (loaded.otherLastSeen != null)
                      Text(
                        'Last seen ${_formatLastSeen(loaded.otherLastSeen!)}',
                        style: const TextStyle(
                            fontSize: 12, color: Colors.white70),
                      ),
                  ],
                ],
              ),
            ],
          );
        },
      ),
      actions: [
        if (widget.chat != null)
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Chat info',
            onPressed: () => context.push(
              RoutesNames.chatInfo(widget.chatId),
              extra: widget.chat,
            ),
          ),
      ],
      elevation: 1,
    );
  }

  Widget _buildAvatar() {
    final initial = widget.chatName.isNotEmpty
        ? widget.chatName[0].toUpperCase()
        : '?';
    return CircleAvatar(
      radius: 18,
      backgroundColor: _avatarColor(widget.chatId),
      child: Text(initial,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }

  Color _avatarColor(String id) {
    const palette = [
      Color(0xFF1A73E8), Color(0xFF0F9D58), Color(0xFFDB4437),
      Color(0xFF673AB7), Color(0xFF00897B), Color(0xFFE91E63),
      Color(0xFF607D8B), Color(0xFFF57C00),
    ];
    final hash = id.codeUnits.fold(0, (s, u) => s + u);
    return palette[hash % palette.length];
  }

  // ---------------------------------------------------------------------------
  // Messages list
  // ---------------------------------------------------------------------------

  Widget _buildMessagesList({
    required List<MessageEntity> messages,
    required String currentUserId,
    required bool isLoadingMore,
  }) {
    return ListView.builder(
      controller: _scrollController,
      reverse: true,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      itemCount: messages.length + (isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        // Loading spinner at the very top (end of reversed list).
        if (isLoadingMore && index == messages.length) {
          return const Padding(
            padding: EdgeInsets.all(12),
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          );
        }

        final message = messages[index];
        final isOwn = message.senderId == currentUserId;

        // Date separator between consecutive messages on different days.
        final separator = _buildDateSeparatorIfNeeded(messages, index);

        return Column(
          children: [
            ?separator,
            _SwipeToReply(
              onReply: () => _setReply(message),
              isOwn: isOwn,
              child: _MessageBubble(
                message: message,
                isOwn: isOwn,
                isGroup: widget.isGroup,
                onLongPress: () => _showMessageOptions(message, isOwn),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget? _buildDateSeparatorIfNeeded(
      List<MessageEntity> messages, int index) {
    final current = _parseDate(messages[index].createdAt);
    if (current == null) return null;

    DateTime? next;
    if (index + 1 < messages.length) {
      next = _parseDate(messages[index + 1].createdAt);
    }

    // In a reversed list, index+1 is an OLDER message.
    if (next == null || !_isSameDay(current, next)) {
      return _DateChip(date: current);
    }
    return null;
  }

  DateTime? _parseDate(String? iso) {
    if (iso == null) return null;
    return DateTime.tryParse(iso)?.toLocal();
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  // ---------------------------------------------------------------------------
  // Input bar
  // ---------------------------------------------------------------------------

  Widget _buildInputBar() {
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: Container(
        color: scheme.surface,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_replyTo != null) _buildReplyPreview(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: TextField(
                        controller: _inputController,
                        minLines: 1,
                        maxLines: 5,
                        maxLength: 2000,
                        textCapitalization: TextCapitalization.sentences,
                        textInputAction: TextInputAction.newline,
                        decoration: const InputDecoration(
                          hintText: 'Message',
                          border: InputBorder.none,
                          counterText: '',
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _inputController,
                    builder: (_, value, child) {
                      final hasText = value.text.trim().isNotEmpty;
                      return AnimatedSwitcher(
                        duration: const Duration(milliseconds: 150),
                        child: hasText
                            ? GestureDetector(
                                key: const ValueKey('send'),
                                onTap: _sendMessage,
                                child: CircleAvatar(
                                  radius: 22,
                                  backgroundColor: scheme.primary,
                                  child: const Icon(Icons.send,
                                      color: Colors.white, size: 20),
                                ),
                              )
                            : GestureDetector(
                                key: const ValueKey('attach'),
                                onTap: _pickAndSendImage,
                                child: CircleAvatar(
                                  radius: 22,
                                  backgroundColor: scheme.surfaceContainerHighest,
                                  child: Icon(Icons.attach_file,
                                      color: scheme.onSurface, size: 20),
                                ),
                              ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReplyPreview() {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      color: scheme.surfaceContainerHighest,
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      child: Row(
        children: [
          Container(width: 3, height: 40, color: scheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _replyTo!.senderId ==
                          context.read<ConversationBloc>().currentUserId
                      ? 'You'
                      : 'Reply',
                  style: TextStyle(
                      color: scheme.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  _replyTo!.isDeleted
                      ? 'This message was deleted'
                      : _replyTo!.content,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 12,
                      color: scheme.onSurface.withValues(alpha: 0.7)),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 18),
            onPressed: _clearReply,
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Long-press menu
  // ---------------------------------------------------------------------------

  void _showMessageOptions(MessageEntity message, bool isOwn) {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.reply),
              title: const Text('Reply'),
              onTap: () {
                Navigator.pop(ctx);
                _setReply(message);
              },
            ),
            if (isOwn && !message.isDeleted && message.type == 'text')
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: const Text('Edit'),
                onTap: () {
                  Navigator.pop(ctx);
                  _showEditDialog(message);
                },
              ),
            if (isOwn && !message.isDeleted)
              ListTile(
                leading:
                    const Icon(Icons.delete_outline, color: Colors.red),
                title: const Text('Delete',
                    style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(ctx);
                  context.read<ConversationBloc>().add(
                        ConversationEvent.deleteMessage(
                            messageId: message.id),
                      );
                },
              ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(MessageEntity message) {
    final controller = TextEditingController(text: message.content);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit message'),
        content: TextField(
          controller: controller,
          autofocus: true,
          minLines: 1,
          maxLines: 5,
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
              final text = controller.text.trim();
              if (text.isNotEmpty && text != message.content) {
                context.read<ConversationBloc>().add(
                      ConversationEvent.editMessage(
                        messageId: message.id,
                        content: text,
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
  // Error
  // ---------------------------------------------------------------------------

  Widget _buildError(String msg) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 12),
          Text(msg),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => context.read<ConversationBloc>().add(
                  ConversationEvent.loadMessages(chatId: widget.chatId),
                ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// Swipe-to-reply wrapper
// =============================================================================

class _SwipeToReply extends StatefulWidget {
  final Widget child;
  final VoidCallback onReply;
  final bool isOwn;

  const _SwipeToReply({
    required this.child,
    required this.onReply,
    required this.isOwn,
  });

  @override
  State<_SwipeToReply> createState() => _SwipeToReplyState();
}

class _SwipeToReplyState extends State<_SwipeToReply> {
  double _offset = 0;
  bool _triggered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        if (details.delta.dx > 0) {
          setState(() {
            _offset = (_offset + details.delta.dx).clamp(0.0, 72.0);
          });
          if (_offset >= 56 && !_triggered) {
            _triggered = true;
            HapticFeedback.lightImpact();
          }
        }
      },
      onHorizontalDragEnd: (_) {
        if (_triggered) widget.onReply();
        setState(() {
          _offset = 0;
          _triggered = false;
        });
      },
      child: Stack(
        children: [
          Positioned(
            left: 12,
            top: 0,
            bottom: 0,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Opacity(
                opacity: (_offset / 56).clamp(0.0, 1.0),
                child: const Icon(Icons.reply, color: Colors.grey, size: 22),
              ),
            ),
          ),
          Transform.translate(
            offset: Offset(_offset, 0),
            child: widget.child,
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// Message bubble
// =============================================================================

class _MessageBubble extends StatelessWidget {
  final MessageEntity message;
  final bool isOwn;
  final bool isGroup;
  final VoidCallback onLongPress;

  const _MessageBubble({
    required this.message,
    required this.isOwn,
    required this.isGroup,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final bgColor = isOwn
        ? scheme.primary
        : scheme.surfaceContainerHighest;
    final textColor = isOwn ? Colors.white : scheme.onSurface;

    return Align(
      alignment: isOwn ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: onLongPress,
        child: Container(
          margin: EdgeInsets.only(
            top: 2,
            bottom: 2,
            left: isOwn ? 60 : 8,
            right: isOwn ? 8 : 60,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(isOwn ? 16 : 4),
              bottomRight: Radius.circular(isOwn ? 4 : 16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Reply quote.
              if (message.replyTo != null) _buildReplyQuote(message.replyTo!, textColor, scheme),
              // Deleted placeholder.
              if (message.isDeleted)
                Text(
                  'This message was deleted',
                  style: TextStyle(
                      color: textColor.withValues(alpha: 0.5),
                      fontStyle: FontStyle.italic,
                      fontSize: 14),
                )
              else if (message.type == 'image')
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    message.content,
                    width: 220,
                    fit: BoxFit.cover,
                    loadingBuilder: (_, child, progress) => progress == null
                        ? child
                        : const SizedBox(
                            width: 220,
                            height: 160,
                            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                          ),
                    errorBuilder: (_, e, s) => const Icon(Icons.broken_image, size: 48),
                  ),
                )
              else
                Text(message.content,
                    style: TextStyle(color: textColor, fontSize: 15)),
              const SizedBox(height: 3),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (message.editedAt != null && !message.isDeleted)
                    Text(
                      'edited  ',
                      style: TextStyle(
                          color: textColor.withValues(alpha: 0.5),
                          fontSize: 10,
                          fontStyle: FontStyle.italic),
                    ),
                  Text(
                    _formatTime(message.createdAt),
                    style: TextStyle(
                        color: textColor.withValues(alpha: 0.65),
                        fontSize: 11),
                  ),
                  if (isOwn) ...[
                    const SizedBox(width: 4),
                    _buildStatusIcon(textColor),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReplyQuote(
      MessageEntity reply, Color textColor, ColorScheme scheme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border(
          left: BorderSide(
            color: isOwn ? Colors.white70 : scheme.primary,
            width: 3,
          ),
        ),
      ),
      child: Text(
        reply.isDeleted ? 'Deleted message' : reply.content,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            color: textColor.withValues(alpha: 0.8),
            fontSize: 12),
      ),
    );
  }

  Widget _buildStatusIcon(Color textColor) {
    return Icon(Icons.done, size: 13, color: textColor.withValues(alpha: 0.65));
  }

  String _formatTime(String? iso) {
    if (iso == null) return '';
    final dt = DateTime.tryParse(iso)?.toLocal();
    if (dt == null) return '';
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}

// =============================================================================
// Date chip separator
// =============================================================================

class _DateChip extends StatelessWidget {
  final DateTime date;
  const _DateChip({required this.date});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: Theme.of(context)
              .colorScheme
              .surfaceContainerHighest
              .withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          _label(),
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context)
                .colorScheme
                .onSurface
                .withValues(alpha: 0.6),
          ),
        ),
      ),
    );
  }

  String _label() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(date.year, date.month, date.day);
    if (d == today) return 'Today';
    if (d == today.subtract(const Duration(days: 1))) return 'Yesterday';
    return '${date.day}/${date.month}/${date.year}';
  }
}
