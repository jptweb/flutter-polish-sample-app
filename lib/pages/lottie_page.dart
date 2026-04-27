import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../widgets/code_block.dart';

class LottiePage extends StatelessWidget {
  const LottiePage({super.key});

  // Animation hosted on lottiefiles.com. .json is the simplest format —
  // .lottie also works (zipped bundle) but JSON has no surprises.
  // If this 404s, grab a new one from lottiefiles.com.
  static const _animationUrl =
      'https://lottie.host/70f0a621-5cf6-4e37-b263-d4d285e51140/c0aaP2mHBZ.json';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('lottie')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Play designer-made vector animations from a JSON file.',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),

          // One line: load and play a Lottie animation straight from a URL.
          // Network loads are great for demos; for production, bundle the
          // .json under assets/ and use Lottie.asset() instead.
          SizedBox(
            height: 300,
            child: Lottie.network(
              _animationUrl,
              repeat: true,
              errorBuilder: (context, error, stackTrace) => const Center(
                child: Text(
                  'Failed to load animation.\nGrab a new URL from lottiefiles.com.',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),
          const CodeBlock(code: '''// From a URL (great for demos):
Lottie.network('https://lottie.host/.../animation.json');

// Or, bundled with your app (recommended for production):
Lottie.asset('assets/lottie/celebration.json');'''),
        ],
      ),
    );
  }
}
