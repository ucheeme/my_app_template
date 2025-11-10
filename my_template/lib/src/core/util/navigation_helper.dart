import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

void goToTab(BuildContext context, int index) {
  AutoTabsRouter.of(context).setActiveIndex(index);
}
