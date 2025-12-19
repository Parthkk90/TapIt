import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../shared/models/event_profile_model.dart';
import '../../shared/widgets/tech_stack_selector.dart';
import '../../shared/widgets/link_input_section.dart';
import '../../auth/presentation/providers/auth_provider.dart';
import '../data/profile_repository.dart';
import '../../../core/di/injection.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return getIt<ProfileRepository>();
});

class CreateProfileScreen extends ConsumerStatefulWidget {
  final String eventId;
  
  const CreateProfileScreen({super.key, required this.eventId});

  @override
  ConsumerState<CreateProfileScreen> createState() => _CreateProfileScreenState();
}

class _CreateProfileScreenState extends ConsumerState<CreateProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _displayNameController = TextEditingController();
  final _titleController = TextEditingController();
  final _companyController = TextEditingController();
  final _bioController = TextEditingController();
  final _pitchController = TextEditingController();
  
  String _selectedRole = 'attendee';
  List<String> _selectedTechStack = [];
  Map<String, String> _links = {};
  File? _profileImage;
  bool _isLoading = false;

  static const List<String> _roles = [
    'attendee',
    'speaker',
    'sponsor',
    'hacker',
    'organizer',
  ];

  @override
  void dispose() {
    _displayNameController.dispose();
    _titleController.dispose();
    _companyController.dispose();
    _bioController.dispose();
    _pitchController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _submitProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final user = ref.read(currentUserProvider);
      if (user == null) throw 'User not authenticated';

      final profileRepo = ref.read(profileRepositoryProvider);
      String? profilePictureUrl;

      // Upload profile picture if selected
      if (_profileImage != null) {
        profilePictureUrl = await profileRepo.uploadProfilePicture(
          user.uid,
          widget.eventId,
          _profileImage!,
        );
      }

      // Create profile
      final profile = EventProfileModel(
        id: '',
        userId: user.uid,
        eventId: widget.eventId,
        role: _selectedRole,
        displayName: _displayNameController.text.trim(),
        title: _titleController.text.trim().isEmpty ? null : _titleController.text.trim(),
        company: _companyController.text.trim().isEmpty ? null : _companyController.text.trim(),
        bio: _bioController.text.trim(),
        techStack: _selectedTechStack,
        interests: [],
        links: _links,
        pitchText: _pitchController.text.trim().isEmpty ? null : _pitchController.text.trim(),
        profilePictureUrl: profilePictureUrl,
        createdAt: DateTime.now(),
      );

      await profileRepo.createEventProfile(profile);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile created successfully!')),
        );
        context.go('/events/${widget.eventId}');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Event Profile'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Profile Picture
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: _profileImage != null
                        ? FileImage(_profileImage!)
                        : null,
                    child: _profileImage == null
                        ? const Icon(Icons.person, size: 60)
                        : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: IconButton(
                        icon: const Icon(Icons.camera_alt, color: Colors.white),
                        onPressed: _pickImage,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Display Name
            TextFormField(
              controller: _displayNameController,
              decoration: const InputDecoration(
                labelText: 'Display Name *',
                hintText: 'How should people address you?',
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your display name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Role Dropdown
            DropdownButtonFormField<String>(
              value: _selectedRole,
              decoration: const InputDecoration(
                labelText: 'Role *',
                prefixIcon: Icon(Icons.badge),
              ),
              items: _roles.map((role) {
                return DropdownMenuItem(
                  value: role,
                  child: Text(role.toUpperCase()),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedRole = value);
                }
              },
            ),
            const SizedBox(height: 16),

            // Title
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Job Title',
                hintText: 'e.g., Senior Flutter Developer',
                prefixIcon: Icon(Icons.work),
              ),
            ),
            const SizedBox(height: 16),

            // Company
            TextFormField(
              controller: _companyController,
              decoration: const InputDecoration(
                labelText: 'Company',
                hintText: 'Where do you work?',
                prefixIcon: Icon(Icons.business),
              ),
            ),
            const SizedBox(height: 16),

            // Bio
            TextFormField(
              controller: _bioController,
              decoration: const InputDecoration(
                labelText: 'Bio *',
                hintText: 'Tell us about yourself (max 150 characters)',
                prefixIcon: Icon(Icons.description),
                alignLabelWithHint: true,
              ),
              maxLines: 3,
              maxLength: 150,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a bio';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Pitch (for hackers/sponsors)
            if (_selectedRole == 'hacker' || _selectedRole == 'sponsor') ...[
              TextFormField(
                controller: _pitchController,
                decoration: InputDecoration(
                  labelText: _selectedRole == 'hacker' ? 'Project Pitch' : 'Sponsor Message',
                  hintText: _selectedRole == 'hacker'
                      ? 'What are you building?'
                      : 'What does your company offer?',
                  prefixIcon: const Icon(Icons.lightbulb),
                  alignLabelWithHint: true,
                ),
                maxLines: 3,
                maxLength: 200,
              ),
              const SizedBox(height: 16),
            ],

            const Divider(height: 32),

            // Tech Stack Selector
            TechStackSelector(
              selectedTags: _selectedTechStack,
              onChanged: (tags) {
                setState(() => _selectedTechStack = tags);
              },
            ),
            
            const Divider(height: 32),

            // Links
            LinkInputSection(
              links: _links,
              onChanged: (links) {
                setState(() => _links = links);
              },
            ),

            const SizedBox(height: 32),

            // Submit Button
            ElevatedButton(
              onPressed: _isLoading ? null : _submitProfile,
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Create Profile'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
