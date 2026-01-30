import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'item_card.dart';
import '../controllers/items_state_controller.dart';

class ItemsListView extends StatelessWidget {
  const ItemsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ItemsStateController>(
      init: ItemsStateController(),
      builder: (controller) => ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.items.length,
        itemBuilder: (context, index) => ItemCard(
          item: controller.items[index],
          isSelected: controller.selectedIndex.value == index,
          onTap: () {
            if (controller.selectedIndex.value != index) {
              controller.selectItem(index);
            } else {
              controller.deselectItem();
            }
          },
        ),
      ),
    );
  }
}
