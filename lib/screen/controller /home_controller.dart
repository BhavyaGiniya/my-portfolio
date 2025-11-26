import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final scrollController = ScrollController();
  int selectedIndex = 0; // 👈 active tab index

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void scrollTo(double position, int index) {
    selectedIndex = index;
    update(); // 👈 refresh UI
    scrollController.animateTo(
      position,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }
}
