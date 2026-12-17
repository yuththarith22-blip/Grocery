import 'package:flutter/material.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/service/grocery_service.dart';
import 'package:grocery_project/ui/grocery/grocery_form.dart';
import 'package:grocery_project/ui/grocery/grocery_tile.dart';

class GroceryScreen extends StatefulWidget {
  const GroceryScreen({super.key, required this.groceryService});

  final GroceryService groceryService;

  @override
  State<GroceryScreen> createState() => _GroceryScreenState();
}

class _GroceryScreenState extends State<GroceryScreen> {
  // Open the form. When it closes, run the code inside .then
  void onCreateGrocery() {
    showModalBottomSheet<Grocery>(
      isScrollControlled: true,
      context: context,
      builder: (context) => const GroceryForm(),
    ).then((newGrocery) {
      // newGrocery is null if the user cancelled
      if (newGrocery != null) {
        setState(() {
          widget.groceryService.addGrocery(newGrocery);
        });
      }
    });
  }

  // Remove a grocery from the list
  void onRemoveGrocery(Grocery grocery) {
    setState(() {
      widget.groceryService.removeGrocery(grocery.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final groceries = widget.groceryService.groceries;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groceries'),
        actions: [
          IconButton(onPressed: onCreateGrocery, icon: const Icon(Icons.add)),
        ],
      ),
      body: groceries.isEmpty
          ? const Center(child: Text('No items added yet.'))
          : ListView.builder(
              itemCount: groceries.length,
              itemBuilder: (context, index) {
                final grocery = groceries[index];
                return Dismissible(
                  key: Key(grocery.id),
                  onDismissed: (direction) => onRemoveGrocery(grocery),
                  child: GroceryTile(grocery: grocery),
                );
              },
            ),
    );
  }
}
