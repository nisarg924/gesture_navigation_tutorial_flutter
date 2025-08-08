import 'package:flutter/material.dart';
import 'package:smartdry/core/constants/dimensions.dart';

class IconTextRow extends StatelessWidget {
  const IconTextRow({super.key, required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(left: Dimensions.w20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(Dimensions.w10),
            height: Dimensions.h40,
            width: Dimensions.w40,
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              shape: BoxShape.circle,
            ),
            child: Icon(icon,size: Dimensions.h20,color: Colors.black,),
          ),
          SizedBox(width: Dimensions.w10,),
          Text(text,style: TextStyle(fontSize: Dimensions.sp18,fontWeight: FontWeight.bold),),
        ],
      ),
    );
  }
}
