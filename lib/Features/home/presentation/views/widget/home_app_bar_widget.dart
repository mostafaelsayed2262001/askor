import 'package:askor/core/const/constants.dart';
import 'package:flutter/material.dart';

PreferredSizeWidget homeAppBarWidget() {
  return AppBar(
    backgroundColor: kSecondaryColor,
    leading: Builder(
      builder:
          (context) => IconButton(
            icon: Icon(Icons.menu, color: kWhiteColor),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
    ),
  );
}
