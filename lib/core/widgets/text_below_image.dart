import 'package:flutter/material.dart';
import 'package:smartdry/core/constants/dimensions.dart';

class TextBelowImage extends StatelessWidget {
  const TextBelowImage({super.key, required this.image, required this.text});
  final String image;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(image,height: Dimensions.h60,width: Dimensions.w60,),
        SizedBox(height: Dimensions.h8),
        Text(text, style:  TextStyle(color: Colors.white, fontSize: Dimensions.sp16)),
      ],
    );
  }
}
