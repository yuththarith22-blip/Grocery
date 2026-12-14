import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itemName = '';
  String quantity = '';
  GroceryCategory itemCategory = GroceryCategory.fruit;

  bool get showNameMessage => itemName.isNotEmpty;
  bool get isNameValid =>
      itemName.length >= 5 && itemName.contains('ronan');

  String get nameMessage =>
      isNameValid ? 'Valid' : '5 chars min and should contain ronan';

  Color get nameMessageColor => isNameValid ? Colors.green : Colors.red;

  bool get showQuantityMessage => quantity.isNotEmpty;

  bool get isQuantityValid {
    final int? value = int.tryParse(quantity);
    return value != null && value >= 5 && value <= 10;
  }

  String get quantityMessage =>
      isQuantityValid ? 'Valid' : 'Quantity must be between 5 and 10';

  Color get quantityMessageColor =>
      isQuantityValid ? Colors.green : Colors.red;

  bool get isFormValid => isNameValid && isQuantityValid;

  void onCreate() {
    final grocery = Grocery(
      name: itemName,
      quantity: int.parse(quantity),
      category: itemCategory,
    );

    Navigator.pop<Grocery>(context, grocery);
  }

  void onCancel() {
    Navigator.pop(context);
  }

  void onNameChanged(String value) {
    setState(() {
      itemName = value;
    });
  }

  void onQuantityChanged(String value) {
    setState(() {
      quantity = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Add a new item', style: TextStyle(fontSize: 20)),
          TextField(
            decoration: const InputDecoration(labelText: 'Title'),
            onChanged: onNameChanged,
          ),
          if (showNameMessage)
            Text(nameMessage, style: TextStyle(color: nameMessageColor)),
          TextField(
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(labelText: 'Quantity'),
            onChanged: onQuantityChanged,
          ),
          if (showQuantityMessage)
            Text(
              quantityMessage,
              style: TextStyle(color: quantityMessageColor),
            ),
          DropdownButton<GroceryCategory>(
            value: itemCategory,
            isExpanded: true,
            items: [
              for (final category in GroceryCategory.values)
                DropdownMenuItem(
                  value: category,
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        color: category.color,
                      ),
                      const SizedBox(width: 10),
                      Text(category.label),
                    ],
                  ),
                ),
            ],
            onChanged: (category) {
              if (category == null) return;
              setState(() {
                itemCategory = category;
              });
            },
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                onPressed: onCancel,
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: const Text('Create'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}