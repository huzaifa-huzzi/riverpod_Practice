import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_practice/Model/ItemModel.dart';

// Provider
final itemProvider =
StateNotifierProvider<ItemNotifier, List<Item>>((ref) {
  return ItemNotifier();
});

// StateNotifier
class ItemNotifier extends StateNotifier<List<Item>> {
  ItemNotifier() : super([]);

  // Add Item
  void addItem(String name) {
    final item = Item(
      id: DateTime.now().toString(),
      name: name,
    );

    state = [...state, item];
  }

  // Update Item
  void updateItem(String id, String name) {
    state = state.map((item) {
      if (item.id == id) {
        return Item(
          id: id,
          name: name,
        );
      }
      return item;
    }).toList();
  }

  // Delete Item
  void deleteItem(String id) {
    state = state.where((item) => item.id != id).toList();
  }
}


class TodoApp extends ConsumerWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(itemProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo App"),
        backgroundColor: Colors.blue,
      ),

      body: items.isEmpty
          ? const Center(
        child: Text(
          "No Items Found",
          style: TextStyle(fontSize: 20),
        ),
      )
          : ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: ListTile(
              title: Text(item.name),
              subtitle: Text(item.id),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      ref
                          .read(itemProvider.notifier)
                          .updateItem(item.id, "Ali");
                    },
                  ),

                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      ref
                          .read(itemProvider.notifier)
                          .deleteItem(item.id);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(itemProvider.notifier).addItem("New Item");
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
