import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key, required this.onAdd});
  final ValueChanged<Grocery> onAdd;

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  List<GroceryCategory> category = GroceryCategory.values;
  GroceryCategory selectCategory = GroceryCategory.fruit;
  String itemName = "";

  bool get showMessage => itemName.isNotEmpty;
  bool get isValueValid => itemName.length >= 5 && itemName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  int quantity = 0;
  bool get validate => quantity >= 5 && quantity <= 10;

  // TODO Task 2.2 : add the selected category state

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => isValueValid && validate;

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    //  2 - Send it back to the GroceryScreen and close the form
    final grocery = Grocery(
      name: itemName,
      quantity: quantity,
      category: selectCategory,
    );
    widget.onAdd(grocery);
    Navigator.pop(context);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itemName = newValue;
    });
  }

  void onQuantityChanged(String newValue) {
    setState(() {
      quantity = int.tryParse(newValue) ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
          TextField(
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(label: Text("Quantity")),
            onChanged: onQuantityChanged,
          ),
          Text(
            validate ? "Valid" : "Quantity must be between 5 and 10",
            style: TextStyle(color: validate ? Colors.green : Colors.red),
          ),
          DropdownButton(
            // alignment: Alignment.centerRight,
            isExpanded: true,
            value: selectCategory,
            items: [
              for (GroceryCategory c in category)
                DropdownMenuItem<GroceryCategory>(
                  value: c,
                  child: Row(
                    spacing: 15,
                    children: [
                      Container(height: 10, width: 10, color: c.color),
                      Text(c.label),
                    ],
                  ),
                ),
            ],
            onChanged: (GroceryCategory? category) {
              if (category == null) return;
              setState(() {
                selectCategory = category;
              });
            },
          ),

          // TODO Task 2.2 : add the category DropdownButton
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: Text("Create"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
