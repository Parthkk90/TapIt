import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../shared/models/event_profile_model.dart';
import '../../auth/presentation/providers/auth_provider.dart';
import '../../connections/presentation/providers/connection_provider.dart';
import '../data/profile_repository.dart';
import '../../../core/di/injection.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return getIt<ProfileRepository>();
});

final eventProfileProvider = FutureProvider.family<EventProfileModel?, (String, String)>((ref, params) {
  return ref.read(profileRepositoryProvider).getEventProfile(params.$1, params.$2);
});

class ProfileViewScreen extends ConsumerStatefulWidget {
  final String eventId;
  final String profileId;
  
  const ProfileViewScreen({
    super.key,
    required this.eventId,
    required this.profileId,
  });

  @override
  ConsumerState<ProfileViewScreen> createState() => _ProfileViewScreenState();
}

class _ProfileViewScreenState extends ConsumerState<ProfileViewScreen> {
  final _noteController = TextEditingController();
  bool _isRequestingConnection = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _requestConnection(EventProfileModel profile) async {
    final note = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Request Connection'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Send a connection request to ${profile.displayName}?'),
            const SizedBox(height: 16),
            TextField(
              controller: _noteController,
              decoration: const InputDecoration(
                labelText: 'Add a note (optional)',
                hintText: 'e.g., Great talking about Flutter!',
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(_noteController.text),
            child: const Text('Send Request'),
          ),
        ],
      ),
    );

    if (note == null) return;

    setState(() => _isRequestingConnection = true);

    try {
      await ref.read(connectionActionsProvider).requestConnection(
        eventId: widget.eventId,
        recipientId: profile.userId,
        contextNote: note.isEmpty ? null : note,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Connection request sent!')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isRequestingConnection = false);
      }
    }
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(eventProfileProvider((widget.eventId, widget.profileId)));
    final currentUser = ref.watch(currentUserProvider);

    return Scaffold(
      body: profileAsync.when(
        data: (profile) {
          if (profile == null) {
            return const Center(child: Text('Profile not found'));
          }

          final isOwnProfile = profile.userId == currentUser?.uid;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Theme.of(context).colorScheme.primary,
                          Theme.of(context).colorScheme.secondary,
                        ],
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundImage: profile.profilePictureUrl != null
                                ? NetworkImage(profile.profilePictureUrl!)
                                : null,
                            child: profile.profilePictureUrl == null
                                ? Text(
                                    profile.displayName[0].toUpperCase(),
                                    style: const TextStyle(fontSize: 32),
                                  )
                                : null,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            profile.displayName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (profile.title != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              profile.title!,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Chip(
                        label: Text(profile.role.toUpperCase()),
                        avatar: const Icon(Icons.badge, size: 16),
                      ),
                      const SizedBox(height: 16),

                      if (profile.company != null) ...[
                        Row(
                          children: [
                            const Icon(Icons.business, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              profile.company!,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                      ],

                      Text(
                        'About',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(profile.bio),
                      const SizedBox(height: 24),

                      if (profile.techStack.isNotEmpty) ...[
                        Text(
                          'Tech Stack',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: profile.techStack
                              .map((tech) => Chip(label: Text(tech)))
                              .toList(),
                        ),
                        const SizedBox(height: 24),
                      ],

                      if (profile.links.isNotEmpty) ...[
                        Text(
                          'Links',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        ...profile.links.entries.map((entry) {
                          return ListTile(
                            leading: const Icon(Icons.link),
                            title: Text(entry.key.toUpperCase()),
                            subtitle: Text(entry.value),
                            trailing: const Icon(Icons.open_in_new),
                            onTap: () => _launchUrl(entry.value),
                          );
                        }).toList(),
                        const SizedBox(height: 24),
                      ],

                      if (!isOwnProfile) ...[
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _isRequestingConnection
                                ? null
                                : () => _requestConnection(profile),
                            icon: _isRequestingConnection
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  )
                                : const Icon(Icons.person_add),
                            label: const Text('Request Connection'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }
}
