import 'package:flutter/material.dart';
import '../providers/thought_provider.dart';

class InsightsScreen extends StatelessWidget {
  final ThoughtProvider provider;

  const InsightsScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final entries = provider.entries;
    final totalSeconds =
        entries.fold<int>(0, (sum, e) => sum + e.durationSeconds);
    final counts = <String, int>{};
    for (final e in entries) {
      for (final m in e.dominantEmotions) {
        counts[m] = (counts[m] ?? 0) + 1;
      }
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      appBar: AppBar(title: const Text('Insights')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          '${entries.length}',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const Text('Entries'),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          '${(totalSeconds / 60).ceil()}m',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const Text('Vented'),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Dominant emotions',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          if (sorted.isEmpty)
            const Text('Save a few dumps to see your emotion breakdown.')
          else
            ...sorted.map((item) {
              final ratio = item.value / entries.length;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${item.key} (${item.value})'),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(value: ratio.clamp(0.0, 1.0)),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}
