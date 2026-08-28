import 'package:flutter/material.dart';

class NavigationController {
  NavigationController._();
  static final NavigationController instance = NavigationController._();

  final ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);

  void setSelectedIndex(int index) {
    selectedIndex.value = index;
  }
}
