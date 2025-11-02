import 'package:flutter/material.dart';
import '../models/extra_item.dart';

class ExtrasSection extends StatelessWidget {
  final List<ExtraItem> extras;
  final Set<String> selectedExtras;
  final Function(String, bool) onExtraChanged;

  const ExtrasSection({
    super.key,
    required this.extras,
    required this.selectedExtras,
    required this.onExtraChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Topping Tambahan',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Column(
            children: extras.take(3).map((extra) {
              final isSelected = selectedExtras.contains(extra.id);
              return CheckboxListTile(
                title: Text(extra.name),
                subtitle: Text('+ Rp ${extra.price.toStringAsFixed(0)}'),
                value: isSelected,
                onChanged: (bool? value) {
                  onExtraChanged(extra.id, value ?? false);
                },
                activeColor: Colors.green,
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
