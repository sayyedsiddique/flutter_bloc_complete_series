// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:flutter_bloc_complete_series/utils/colors/colors.dart';

class RoundButton extends StatelessWidget {
  final String lable;
  final VoidCallback onPress;
  final double height;
  final double width;

  const RoundButton({
    Key? key,
    required this.lable,
    required this.onPress,
    required this.height,
    required this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPress,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: AppColors.buttonColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(lable, style: TextStyle(color: AppColors.whiteColor,)),
        ),
      ),
    );
  }
}
