import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

import '../widgets/code_block.dart';

class ConfettiPage extends StatefulWidget {
  const ConfettiPage({super.key});

  @override
  State<ConfettiPage> createState() => _ConfettiPageState();
}

class _ConfettiPageState extends State<ConfettiPage> {
  // The controller drives the burst. Hang onto it for the lifetime of the page.
  final _controller = ConfettiController(duration: const Duration(seconds: 2));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('confetti')),
      // Stack lets the confetti widget overlay everything else on the page.
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Burst of celebratory particles.',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 60),
              Center(
                child: FilledButton.icon(
                  icon: const Icon(Icons.celebration),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    child: Text(
                      'I made it through IGME-340!',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  // Tap -> fire the confetti.
                  onPressed: () => _controller.play(),
                ),
              ),
              const SizedBox(height: 60),
              const CodeBlock(code: '''final controller = ConfettiController(
  duration: Duration(seconds: 2),
);

ConfettiWidget(
  confettiController: controller,
  blastDirectionality: BlastDirectionality.explosive,
  numberOfParticles: 30,
);

// Then trigger it from any onPressed:
controller.play();'''),
            ],
          ),

          // The confetti emitter itself. Place it where you want the burst
          // to originate from. blastDirectionality.explosive shoots in all
          // directions; pi/2 shoots straight down.
          ConfettiWidget(
            confettiController: _controller,
            blastDirectionality: BlastDirectionality.explosive,
            numberOfParticles: 30,
            maxBlastForce: 20,
            minBlastForce: 8,
            gravity: 0.3,
            shouldLoop: false,
            colors: const [
              Colors.indigo,
              Colors.amber,
              Colors.pinkAccent,
              Colors.tealAccent,
              Colors.orange,
            ],
          ),
        ],
      ),
    );
  }
}
