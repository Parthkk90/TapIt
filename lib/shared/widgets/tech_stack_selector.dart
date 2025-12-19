import 'package:flutter/material.dart';

class TechStackSelector extends StatefulWidget {
  final List<String> selectedTags;
  final Function(List<String>) onChanged;
  
  const TechStackSelector({
    super.key,
    required this.selectedTags,
    required this.onChanged,
  });

  @override
  State<TechStackSelector> createState() => _TechStackSelectorState();
}

class _TechStackSelectorState extends State<TechStackSelector> {
  final _customTagController = TextEditingController();
  
  static const List<String> _popularTags = [
    'Flutter', 'React', 'Node.js', 'Python', 'Java',
    'TypeScript', 'JavaScript', 'Kotlin', 'Swift', 'Go',
    'Rust', 'C++', 'C#', '.NET', 'PHP',
    'Ruby', 'Vue.js', 'Angular', 'Next.js', 'Django',
    'Spring Boot', 'FastAPI', 'Express', 'MongoDB', 'PostgreSQL',
    'MySQL', 'Redis', 'Docker', 'Kubernetes', 'AWS',
    'Azure', 'GCP', 'Firebase', 'GraphQL', 'REST API',
    'Machine Learning', 'AI', 'TensorFlow', 'PyTorch', 'React Native',
    'Android', 'iOS', 'DevOps', 'CI/CD', 'Git',
  ];

  @override
  void dispose() {
    _customTagController.dispose();
    super.dispose();
  }

  void _toggleTag(String tag) {
    final newTags = List<String>.from(widget.selectedTags);
    if (newTags.contains(tag)) {
      newTags.remove(tag);
    } else {
      if (newTags.length < 10) {
        newTags.add(tag);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Maximum 10 tags allowed')),
        );
        return;
      }
    }
    widget.onChanged(newTags);
  }

  void _addCustomTag() {
    final tag = _customTagController.text.trim();
    if (tag.isEmpty) return;
    
    if (widget.selectedTags.contains(tag)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tag already added')),
      );
      return;
    }
    
    if (widget.selectedTags.length >= 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Maximum 10 tags allowed')),
      );
      return;
    }
    
    _toggleTag(tag);
    _customTagController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tech Stack',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'Select up to 10 technologies you work with',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 12),
        
        // Selected Tags Display
        if (widget.selectedTags.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.selectedTags.map((tag) {
              return Chip(
                label: Text(tag),
                onDeleted: () => _toggleTag(tag),
                deleteIcon: const Icon(Icons.close, size: 18),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
        ],
        
        // Add Custom Tag
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _customTagController,
                decoration: const InputDecoration(
                  hintText: 'Add custom technology',
                  isDense: true,
                ),
                onSubmitted: (_) => _addCustomTag(),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: _addCustomTag,
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Popular Tags
        Text(
          'Popular Technologies',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _popularTags.map((tag) {
            final isSelected = widget.selectedTags.contains(tag);
            return FilterChip(
              label: Text(tag),
              selected: isSelected,
              onSelected: (_) => _toggleTag(tag),
            );
          }).toList(),
        ),
      ],
    );
  }
}
