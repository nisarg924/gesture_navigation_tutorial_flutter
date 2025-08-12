import 'package:flutter/material.dart';
import 'package:smartdry/core/constants/dimensions.dart';

class GestureSuggestionIcon extends StatelessWidget {
  const GestureSuggestionIcon({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/hand_gesture.png",height: Dimensions.h60,width: Dimensions.w60,),
        SizedBox(height: Dimensions.h8),
        Text(text, style:  TextStyle(color: Colors.white, fontSize: Dimensions.sp16)),
      ],
    );
  }
}
