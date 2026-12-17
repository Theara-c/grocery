import 'package:flutter/material.dart';

import '../../models/grocery.dart';

class GroceryTile extends StatelessWidget {
  const GroceryTile({
    super.key,
    required this.grocery,
    required this.onSelectedMode,
    required this.mode,
    required this.action,
    required this.selectedItem
  });

  final Grocery grocery;
  final ValueChanged<String> onSelectedMode;
  final Mode mode;
  final ValueChanged<String> action;
  final List<String> selectedItem;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        onLongPress: (mode  == Mode.normal) ? () =>onSelectedMode(grocery.id) : null,
        // TODO Task 1.1 : display a 20x20 square with the category color
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (mode == Mode.selection)
              Checkbox(
                value: selectedItem.contains(grocery.id),
                onChanged: (_) {
                  action(grocery.id);
                  }),
            Container(
              height: 20,
              width: 20,
              color: grocery.category.color,
            ),
          ],
        ),

        title: Text(grocery.name),

        // TODO Task 1.2 : display the grocery quantity
        trailing: Text(
          "${grocery.quantity}",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
