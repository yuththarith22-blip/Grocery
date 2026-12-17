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
  // Task 1.3 + Part 3
  Future<void> onCreateGrocery() async {
    // Open the form in a modal bottom sheet and wait for its result
    final Grocery? newGrocery = await showModalBottomSheet<Grocery>(
      isScrollControlled: true,
      context: context,
      builder: (context) => const GroceryForm(),
    );

    // null => the user cancelled
    if (newGrocery == null) return;

    // Add it with the service, then refresh the screen
    setState(() {
      widget.groceryService.addGrocery(newGrocery);
    });
  }

  // Task 4.1
  void onRemoveGrocery(Grocery grocery) {
    setState(() {
      widget.groceryService.removeGrocery(grocery.id);
    });
  }

  Widget get content {
    Widget content = const Center(child: Text('No items added yet.'));

    List<Grocery> allGrocery = widget.groceryService.groceries;
    if (allGrocery.isNotEmpty) {
      content = ListView.builder(
        itemCount: allGrocery.length,
        itemBuilder: (context, index) {
          Grocery grocery = allGrocery[index];

          // Task 4.2 : swipe to remove.
          // The key is the grocery id (NOT the index): ids stay attached to
          // their item when the list changes, indexes do not.
          return Dismissible(
            key: Key(grocery.id),
            onDismissed: (direction) => onRemoveGrocery(grocery),
            child: GroceryTile(grocery: grocery),
          );
        },
      );
    }
    return content;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: onCreateGrocery, icon: const Icon(Icons.add)),
        ],
        title: const Text('Your Groceries'),
      ),
      body: content,
    );
  }
}
