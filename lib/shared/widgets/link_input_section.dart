import 'package:flutter/material.dart';

class LinkInputSection extends StatefulWidget {
  final Map<String, String> links;
  final Function(Map<String, String>) onChanged;
  
  const LinkInputSection({
    super.key,
    required this.links,
    required this.onChanged,
  });

  @override
  State<LinkInputSection> createState() => _LinkInputSectionState();
}

class _LinkInputSectionState extends State<LinkInputSection> {
  final Map<String, TextEditingController> _controllers = {};
  
  static const Map<String, IconData> _linkTypes = {
    'github': Icons.code,
    'linkedin': Icons.work,
    'twitter': Icons.alternate_email,
    'portfolio': Icons.web,
    'blog': Icons.article,
    'youtube': Icons.video_library,
    'instagram': Icons.photo_camera,
  };

  @override
  void initState() {
    super.initState();
    for (final entry in _linkTypes.entries) {
      _controllers[entry.key] = TextEditingController(
        text: widget.links[entry.key] ?? '',
      );
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _updateLink(String key, String value) {
    final newLinks = Map<String, String>.from(widget.links);
    if (value.trim().isEmpty) {
      newLinks.remove(key);
    } else {
      newLinks[key] = value.trim();
    }
    widget.onChanged(newLinks);
  }

  String _getLinkPrefix(String key) {
    switch (key) {
      case 'github':
        return 'github.com/';
      case 'linkedin':
        return 'linkedin.com/in/';
      case 'twitter':
        return 'twitter.com/';
      case 'portfolio':
        return 'https://';
      case 'blog':
        return 'https://';
      case 'youtube':
        return 'youtube.com/@';
      case 'instagram':
        return 'instagram.com/';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Social Links',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'Add links to your profiles (optional)',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 16),
        
        ..._linkTypes.entries.map((entry) {
          final key = entry.key;
          final icon = entry.value;
          final controller = _controllers[key]!;
          
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: key.toUpperCase(),
                hintText: _getLinkPrefix(key),
                prefixIcon: Icon(icon),
                suffixIcon: controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          controller.clear();
                          _updateLink(key, '');
                          setState(() {});
                        },
                      )
                    : null,
              ),
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.next,
              onChanged: (value) => _updateLink(key, value),
            ),
          );
        }).toList(),
      ],
    );
  }
}
