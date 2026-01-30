import 'package:get/get.dart';
import '../models/item_model.dart';

class ItemsStateController extends GetxController {
  Rxn<int> selectedIndex = Rxn<int>();

  final List<ItemModel> items = [
    ItemModel(
      title: 'Item 1',
      description: 'This is the description of the first item',
    ),
    ItemModel(
      title: 'Item 2',
      description: 'This is the description of the second item',
    ),
    ItemModel(
      title: 'Item 3',
      description: 'This is the description of the third item',
    ),
    ItemModel(
      title: 'Item 4',
      description: 'This is the description of the fourth item',
    ),
  ];

  void selectItem(int index) {
    selectedIndex.value = index;
  }

  void deselectItem() {
    selectedIndex.value = null;
  }
}
