import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _entries = [
    _Entry(
      route: '/animate',
      name: 'flutter_animate',
      blurb: 'Chainable animations you tack onto any widget.',
      icon: Icons.auto_awesome,
    ),
    _Entry(
      route: '/skeletonizer',
      name: 'skeletonizer',
      blurb: 'Instant loading-state skeletons for any widget tree.',
      icon: Icons.view_agenda_outlined,
    ),
    _Entry(
      route: '/lottie',
      name: 'lottie',
      blurb: 'Play designer-made vector animations from a JSON file.',
      icon: Icons.movie_filter_outlined,
    ),
    _Entry(
      route: '/confetti',
      name: 'confetti',
      blurb: 'Burst of celebratory particles from any point on screen.',
      icon: Icons.celebration_outlined,
    ),
    _Entry(
      route: '/share',
      name: 'share_plus',
      blurb: 'Open the native share sheet with one line of code.',
      icon: Icons.ios_share,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('IGME-340 polish packages'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _entries.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final entry = _entries[i];
          return Card(
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Icon(entry.icon, size: 32),
              title: Text(
                entry.name,
                style: const TextStyle(
                    fontFamily: 'monospace', fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(entry.blurb),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, entry.route),
            ),
          );
        },
      ),
    );
  }
}

class _Entry {
  const _Entry({
    required this.route,
    required this.name,
    required this.blurb,
    required this.icon,
  });

  final String route;
  final String name;
  final String blurb;
  final IconData icon;
}
