import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'counter_provider.dart';

class CounterPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Counter App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Counter: $count",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () => ref.read(counterProvider.notifier).state++,
              child: Text("Increment"),
            ),
            ElevatedButton(
              onPressed: () => ref.read(counterProvider.notifier).state--,
              child: Text("Decrement"),
            ),
            ElevatedButton(
              onPressed: () => ref.read(counterProvider.notifier).state = 0,
              child: Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}
