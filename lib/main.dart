import 'package:flutter/material.dart';

/// Splits a bill between people, with an optional service percentage.
double splitBill(double total, int people, double servicePercent) {
  if (people < 1) throw ArgumentError('people must be >= 1');
  return total * (1 + servicePercent / 100) / people;
}

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'قسّم الفاتورة',
        theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
        builder: (c, child) =>
            Directionality(textDirection: TextDirection.rtl, child: child!),
        home: const SplitPage(),
      );
}

class SplitPage extends StatefulWidget {
  const SplitPage({super.key});
  @override
  State<SplitPage> createState() => _SplitPageState();
}

class _SplitPageState extends State<SplitPage> {
  final _total = TextEditingController();
  int _people = 2;
  double _service = 0;

  @override
  Widget build(BuildContext context) {
    final total = double.tryParse(_total.text) ?? 0;
    final each = splitBill(total, _people, _service);
    return Scaffold(
      appBar: AppBar(title: const Text('قسّم الفاتورة')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          TextField(
            key: const Key('total'),
            controller: _total,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'المبلغ الكلي'),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          Row(children: [
            const Text('عدد الأشخاص'),
            IconButton(
                key: const Key('minus'),
                onPressed: _people > 1 ? () => setState(() => _people--) : null,
                icon: const Icon(Icons.remove)),
            Text('$_people', key: const Key('people')),
            IconButton(
                key: const Key('plus'),
                onPressed: () => setState(() => _people++),
                icon: const Icon(Icons.add)),
          ]),
          Text('الخدمة: ${_service.round()}%'),
          Slider(
              key: const Key('service'),
              value: _service,
              max: 30,
              divisions: 30,
              onChanged: (v) => setState(() => _service = v)),
          const SizedBox(height: 16),
          Text('نصيب كل شخص: ${each.toStringAsFixed(2)}',
              key: const Key('each'),
              style: Theme.of(context).textTheme.headlineSmall),
        ]),
      ),
    );
  }
}
