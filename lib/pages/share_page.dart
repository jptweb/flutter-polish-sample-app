import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../widgets/code_block.dart';

class SharePage extends StatefulWidget {
  const SharePage({super.key});

  @override
  State<SharePage> createState() => _SharePageState();
}

class _SharePageState extends State<SharePage> {
  final _controller = TextEditingController(
    text: 'Check out IGME-340 — best class at RIT!',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('share_plus')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Open the native share sheet with one line of code.',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _controller,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Text to share',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: FilledButton.icon(
              icon: const Icon(Icons.share),
              label: const Text('Share'),
              // The single line that fires the OS share sheet.
              onPressed: () => SharePlus.instance.share(
                ShareParams(text: _controller.text),
              ),
            ),
          ),
          const SizedBox(height: 32),
          const CodeBlock(code: '''import 'package:share_plus/share_plus.dart';

// One line — opens the native share sheet on iOS/Android,
// falls back to a web share dialog on web.
SharePlus.instance.share(
  ShareParams(text: 'Hello from my app!'),
);'''),
        ],
      ),
    );
  }
}
