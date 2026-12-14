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
  Future<void> onCreateGrocery() async {
    final Grocery? newGrocery = await showModalBottomSheet<Grocery>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: const GroceryForm(),
      ),
    );

    if (!mounted || newGrocery == null) return;

    widget.groceryService.addGrocery(newGrocery);
    setState(() {});
  }

  void onRemoveGrocery(Grocery grocery) {
    widget.groceryService.removeGrocery(grocery.id);
    setState(() {});
  }

  Widget get content {
    final groceries = widget.groceryService.groceries;

    if (groceries.isEmpty) {
      return const Center(child: Text('No items added yet.'));
    }

    return ListView.builder(
      itemCount: groceries.length,
      itemBuilder: (context, index) {
        final grocery = groceries[index];

        return Dismissible(
          key: ValueKey(grocery.id),
          onDismissed: (_) => onRemoveGrocery(grocery),
          child: GroceryTile(grocery: grocery),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: onCreateGrocery,
            icon: const Icon(Icons.add),
          ),
        ],
        title: const Text('Your Groceries'),
      ),
      body: content,
    );
  }
}