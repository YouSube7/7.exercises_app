import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmogyWidget extends StatelessWidget {
  const EmogyWidget({super.key , required this.icon});
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: Colors.blue[300],
          borderRadius: BorderRadius.circular(12.r)
      ),
      child: Text(icon , style: TextStyle(
        fontSize: 22.sp,
      ),),
    );
  }
}
