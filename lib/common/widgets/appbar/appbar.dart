
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/device_helper.dart';

class UAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UAppBar(
      {super.key, this.showBackArrow = false, this.title, this.actions, this.leadingWidget});

  final bool showBackArrow;
  final String? title;
  final Widget? leadingWidget;
  final List<Widget>? actions;
 
  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leading: showBackArrow
          ? IconButton(
          onPressed: () {Get.back();}, icon: Icon(Icons.arrow_back_ios, color: Colors.white,))
          : leadingWidget,
      title: Text(title.toString(), style: Theme.of(context).textTheme.headlineSmall,),
      actions: actions,
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(UDeviceHelper.getAppBarHeight());
}