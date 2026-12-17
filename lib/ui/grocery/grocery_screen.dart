import 'package:flutter/material.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/service/grocery_service.dart';
import 'package:grocery_project/ui/grocery/grocery_form.dart';
import 'package:grocery_project/ui/grocery/grocery_tile.dart';

class GroceryScreen extends StatefulWidget {
  const GroceryScreen({super.key, required this.groceryService});

  final GroceryService groceryService;

  @override
  State<GroceryScreen> createState() {
    return _GroceryScreenState();
  }
}

class _GroceryScreenState extends State<GroceryScreen> {
  //state for long press
  Mode mode = Mode.normal;
  List<String> selectedItem = [];
  void onAdd(Grocery g) {
    widget.groceryService.addGrocery(g);
    setState(() {});
  }

  void onSelectedMode(String id) {
    setState(() {
      mode = Mode.selection;
      selectedItem.add(id);
    });
  }

  void onCancelSeletedMode() {
    setState(() {
      mode = Mode.normal;
      selectedItem.clear();
    });
  }

  void onCreateGrocery() {
    // TODO Task 1.3 : open the GroceryForm in a modal bottom sheet
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) => GroceryForm(onAdd: onAdd),
    );

    // TODO Part 3 : get the created grocery,
    //   add it using the grocery service and refresh the screen
  }

  // TODO Part 4 : create onRemoveGrocery(Grocery grocery)
  //   remove the grocery using the grocery service and refresh the screen
  void onRemoveGrocery(Grocery g) {
    widget.groceryService.removeGrocery(g.id);
    setState(() {});
  }

  void onDeletedGrocery() {
    widget.groceryService.removeSelectedGrocery(selectedItem);
    setState(() {
      selectedItem.clear();
      mode = Mode.normal;
    });
  }

  Widget get content {
    Widget content = const Center(child: Text('No items added yet.'));

    List<Grocery> allGrocery = widget.groceryService.groceries;
    if (allGrocery.isNotEmpty) {
      content = ListView.builder(
        itemCount: widget.groceryService.groceries.length,
        itemBuilder: (context, index) {
          Grocery grocery = widget.groceryService.groceries[index];

          // TODO Part 4 : wrap the tile in a Dismissible to remove it on swipe
          return Dismissible(
            key: ValueKey(grocery.id),
            direction:  mode == Mode.selection
                ? DismissDirection.none
                : DismissDirection.horizontal,
            onDismissed: (_) => onRemoveGrocery(grocery),
            child: GroceryTile(
              grocery: grocery,
              onSelectedMode: onSelectedMode,
              mode: mode,
              action: getSelectedItem,
              selectedItem: selectedItem,
            ),
          );
        },
      );
    }
    return content;
  }

  void getSelectedItem(String id) {
    setState(() {
      if (selectedItem.contains(id)) {
        selectedItem.remove(id);
      } else {
        selectedItem.add(id);
      }
    });
  }

  String get getAppbar => (mode == Mode.normal)
      ? "Your Groceries"
      : "${selectedItem.length} selected";
  VoidCallback get getOnPressAction =>
      (mode == Mode.normal) ? onCreateGrocery : onCancelSeletedMode;
  IconData get getActionIcon =>
      (mode == Mode.normal) ? Icons.add : Icons.cancel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          if (mode == Mode.selection)
            IconButton(onPressed: onDeletedGrocery, icon: Icon(Icons.delete)),
          IconButton(onPressed: getOnPressAction, icon: Icon(getActionIcon)),
        ],
        title: Text(getAppbar),
      ),
      body: content,
    );
  }
}
