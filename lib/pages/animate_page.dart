import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../widgets/code_block.dart';

class AnimatePage extends StatefulWidget {
  const AnimatePage({super.key});

  @override
  State<AnimatePage> createState() => _AnimatePageState();
}

class _AnimatePageState extends State<AnimatePage> {
  // Bumping this key rebuilds the animated subtree, which restarts every
  // .animate() chain inside it. That's how the "Replay" button works.
  Key _replayKey = UniqueKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('flutter_animate')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Chainable animations on any widget.',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          // The animated demo. The KeyedSubtree lets us "replay" everything
          // by swapping the key, which forces a rebuild.
          KeyedSubtree(
            key: _replayKey,
            child: Column(
              children: [
                // 1. Fade + slide in.
                const Text(
                  'Welcome!',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                )
                    .animate()
                    .fadeIn(duration: 600.ms)
                    .slideY(begin: 0.3, end: 0),

                const SizedBox(height: 32),

                // 2. Looping shimmer on a "NEW!" badge.
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'NEW!',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                )
                    .animate(onPlay: (c) => c.repeat())
                    .shimmer(duration: 1500.ms, color: Colors.white70),

                const SizedBox(height: 32),

                // 3. Chained: fade in -> grow -> shrink back.
                const Icon(Icons.star, size: 80, color: Colors.amber)
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .then(delay: 200.ms)
                    .scale(
                      begin: const Offset(1, 1),
                      end: const Offset(1.4, 1.4),
                      duration: 300.ms,
                    )
                    .then()
                    .scale(
                      begin: const Offset(1, 1),
                      end: const Offset(1 / 1.4, 1 / 1.4),
                      duration: 300.ms,
                    ),
              ],
            ),
          ),

          const SizedBox(height: 32),
          Center(
            child: FilledButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text('Replay'),
              onPressed: () => setState(() => _replayKey = UniqueKey()),
            ),
          ),
          const SizedBox(height: 24),

          // The minimal code that powers the demo above.
          const CodeBlock(code: '''Text('Welcome!')
  .animate()
  .fadeIn(duration: 600.ms)
  .slideY(begin: 0.3, end: 0);

Container(...)
  .animate(onPlay: (c) => c.repeat())
  .shimmer(duration: 1500.ms);

Icon(Icons.star)
  .animate()
  .fadeIn()
  .then(delay: 200.ms)
  .scale(end: Offset(1.4, 1.4));'''),
        ],
      ),
    );
  }
}
