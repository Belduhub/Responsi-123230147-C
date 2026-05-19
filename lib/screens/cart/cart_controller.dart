import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/cart_model.dart';
import '../../services/hive_service.dart';
import '../../services/auth_service.dart';

class CartController extends GetxController {
  var cartItems = <CartModel>[].obs;
  var totalQuantity = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  void loadCart() async {
    String currentUser = await AuthService.getUsername() ?? '';
    cartItems.value = HiveService.getCartByUsername(currentUser);
    calculateTotal();
  }

  void calculateTotal() {
    int total = 0;
    for (var item in cartItems) {
      total += item.qty;
    }
    totalQuantity.value = total;
  }

  void updateQuantity(int index, bool isIncrement) async {
    if (isIncrement) {
      cartItems[index].qty++;
    } else {
      if (cartItems[index].qty > 1) {
        cartItems[index].qty--;
      }
    }
    
    await cartItems[index].save();
    loadCart();
  }

  void deleteItem(int index) {
    Get.defaultDialog(
      title: "Hapus Item",
      middleText: "Yakin ingin menghapus item ini dari keranjang?",
      textConfirm: "Ya, Hapus",
      textCancel: "Batal",
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () async {
        String currentUser = await AuthService.getUsername() ?? '';

        List<dynamic> keys = HiveService.getCartKeysByUsername(currentUser);
        int hiveKey = keys[index];

        await HiveService.deleteCartItem(hiveKey);

        Get.back();
        loadCart();
        Get.snackbar('Berhasil', 'Item dihapus dari keranjang');
      },
    );
  }
}
