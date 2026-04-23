import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExercisesTile extends StatelessWidget {
  const ExercisesTile({super.key , required this.icon , required this.color , required this.nameOfExer , required this.numOfExer});
  final Icon icon;
  final Color color;
  final String nameOfExer;
  final int numOfExer;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 25.w, vertical: 10.h),
      padding: EdgeInsets.symmetric(horizontal: 15.w , vertical: 15.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: icon,
          ),
          SizedBox(width: 10.w,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(nameOfExer , style: TextStyle(
                color: Colors.black,
                fontSize: 17.sp,
              ),),
              Text(numOfExer.toString()  , style: TextStyle(
                color: Colors.black,
                fontSize: 15.sp,
              ),),
            ],
          ),
          Spacer(),
          Icon(
            Icons.more_horiz,
            color: Colors.black,
            size: 20.sp,
          )
        ],
      ),
    );
  }
}
