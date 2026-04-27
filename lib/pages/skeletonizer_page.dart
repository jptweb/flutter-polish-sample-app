import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../widgets/code_block.dart';

class SkeletonizerPage extends StatefulWidget {
  const SkeletonizerPage({super.key});

  @override
  State<SkeletonizerPage> createState() => _SkeletonizerPageState();
}

class _SkeletonizerPageState extends State<SkeletonizerPage> {
  bool _loading = true;

  // Pretend this came back from an API.
  static const _fakePosts = [
    _Post('Hot dogs are sandwiches', 'Posted by sandwich_truther · 2h ago'),
    _Post('My cat ignored me again', 'Posted by cat_servant_42 · 4h ago'),
    _Post('Flutter > everything', 'Posted by dart_or_die · 6h ago'),
    _Post('Why is my coffee gone', 'Posted by tired_dev · 1d ago'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('skeletonizer')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Wrap any widget tree to show a loading skeleton.',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Toggle between loading and loaded states.
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: true, label: Text('Loading')),
              ButtonSegment(value: false, label: Text('Loaded')),
            ],
            selected: {_loading},
            onSelectionChanged: (s) => setState(() => _loading = s.first),
          ),
          const SizedBox(height: 20),

          // The whole trick: wrap the widget tree in Skeletonizer.
          // When `enabled: true`, every Text/Icon/etc. becomes a shimmering
          // gray placeholder shaped like the real content.
          Skeletonizer(
            enabled: _loading,
            child: Column(
              children: [
                for (final post in _fakePosts)
                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.person)),
                      title: Text(post.title),
                      subtitle: Text(post.subtitle),
                      trailing: const Icon(Icons.more_vert),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const CodeBlock(code: '''Skeletonizer(
  enabled: isLoading,
  child: ListView(
    children: [
      for (final post in posts)
        Card(child: ListTile(
          title: Text(post.title),
          subtitle: Text(post.subtitle),
        )),
    ],
  ),
);'''),
        ],
      ),
    );
  }
}

class _Post {
  const _Post(this.title, this.subtitle);
  final String title;
  final String subtitle;
}
