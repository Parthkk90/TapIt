import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../shared/models/connection_model.dart';
import '../../auth/presentation/providers/auth_provider.dart';
import 'providers/connection_provider.dart';

class ConnectionsScreen extends ConsumerStatefulWidget {
  final String? eventId;
  
  const ConnectionsScreen({super.key, this.eventId});

  @override
  ConsumerState<ConnectionsScreen> createState() => _ConnectionsScreenState();
}

class _ConnectionsScreenState extends ConsumerState<ConnectionsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(currentUserProvider);
    
    if (widget.eventId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Connections')),
        body: const Center(child: Text('No event selected')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Connections'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Accepted', icon: Icon(Icons.check_circle_outline)),
            Tab(text: 'Pending', icon: Icon(Icons.pending_outlined)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _AcceptedConnectionsTab(eventId: widget.eventId!, userId: currentUser?.uid),
          _PendingRequestsTab(eventId: widget.eventId!, userId: currentUser?.uid),
        ],
      ),
    );
  }
}

class _AcceptedConnectionsTab extends ConsumerWidget {
  final String eventId;
  final String? userId;

  const _AcceptedConnectionsTab({required this.eventId, this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectionsAsync = ref.watch(myConnectionsProvider(eventId));

    return connectionsAsync.when(
      data: (connections) {
        if (connections.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.people_outline, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'No connections yet',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                const Text('Start networking by scanning badges!'),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: connections.length,
          itemBuilder: (context, index) {
            return _ConnectionCard(connection: connections[index], userId: userId);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
    );
  }
}

class _PendingRequestsTab extends ConsumerWidget {
  final String eventId;
  final String? userId;

  const _PendingRequestsTab({required this.eventId, this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requestsAsync = ref.watch(pendingRequestsProvider(eventId));

    return requestsAsync.when(
      data: (requests) {
        if (requests.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'No pending requests',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: requests.length,
          itemBuilder: (context, index) {
            final request = requests[index];
            final isReceived = request.recipientId == userId;
            
            return _PendingRequestCard(
              connection: request,
              isReceived: isReceived,
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
    );
  }
}

class _ConnectionCard extends StatelessWidget {
  final ConnectionModel connection;
  final String? userId;

  const _ConnectionCard({required this.connection, this.userId});

  @override
  Widget build(BuildContext context) {
    final isRequester = connection.requesterId == userId;
    final displayName = isRequester ? 'Connection' : 'Connection';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: Text(displayName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (connection.contextNote != null) ...[
              const SizedBox(height: 4),
              Text(connection.contextNote!, maxLines: 2),
            ],
            if (connection.tags.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 4,
                children: connection.tags
                    .take(3)
                    .map((tag) => Chip(
                          label: Text(tag, style: const TextStyle(fontSize: 10)),
                          visualDensity: VisualDensity.compact,
                        ))
                    .toList(),
              ),
            ],
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

class _PendingRequestCard extends ConsumerWidget {
  final ConnectionModel connection;
  final bool isReceived;

  const _PendingRequestCard({
    required this.connection,
    required this.isReceived,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isReceived ? 'Connection Request' : 'Request Sent',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        isReceived ? 'Wants to connect' : 'Awaiting response',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (connection.contextNote != null) ...[
              const SizedBox(height: 12),
              Text(connection.contextNote!),
            ],
            if (isReceived) ...[
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () async {
                      try {
                        await ref.read(connectionActionsProvider)
                            .rejectConnection(connection.id);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Request rejected')),
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error: $e')),
                          );
                        }
                      }
                    },
                    child: const Text('Reject'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () async {
                      try {
                        await ref.read(connectionActionsProvider)
                            .acceptConnection(connection.id);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Connection accepted!')),
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error: $e')),
                          );
                        }
                      }
                    },
                    child: const Text('Accept'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
