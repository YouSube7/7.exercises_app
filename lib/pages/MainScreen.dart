import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/EmogyWidget.dart';
import '../widgets/ExercisesTile.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.h),
              child: Column(
                children: [
                  SizedBox(height: 35.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hi, YouSube7', style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 17.sp,
                          ),),
                          Text('09 Oct, 2025', style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                          ),),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue[300],
                          borderRadius: BorderRadius.circular(15.r)
                        ),
                        child: Icon(
                          Icons.notifications,
                          color: Colors.white,
                          size: 22.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 25.h,),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                    decoration: BoxDecoration(
                      color: Colors.blue[300],
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Center(
                      child: TextFormField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Search',
                          hintStyle: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.white,
                          )
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('How do you feel?' , style: TextStyle(
                        color: Colors.white,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                      ),),
                      Icon(Icons.more_horiz , color: Colors.white, size: 25.sp,),
                    ],
                  ),
                  SizedBox(height: 15.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          EmogyWidget(icon: '😔',),
                          Text('Very Bad', style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.sp,
                          ),)
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          EmogyWidget(icon: '☹',),
                          Text('Bad', style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.sp,
                          ),)
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          EmogyWidget(icon: '😊',),
                          Text('Fine', style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.sp,
                          ),)
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          EmogyWidget(icon: '😘',),
                          Text('Well', style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.sp,
                          ),)
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          EmogyWidget(icon: '🥰',),
                          Text('Excellent', style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.sp,
                          ),)
                        ],
                      ),
                    ],
                  ),

                ],
              ),
            ),
            SizedBox(height: 25.h,),
            Expanded(
                child: ListView(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blue[300],
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(25.r),
                        ),
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 5.h,),
                          Center(
                            child: Container(
                              width: 100.h,
                              height: 5.h,
                              decoration: BoxDecoration(
                                color: Colors.grey[400],
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                            ),
                          ),
                          SizedBox(height: 15.h,),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 25.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Exercises' ,style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.bold,
                                ),),
                                Icon(
                                  Icons.more_horiz,
                                  color: Colors.black,
                                  size: 25.sp,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10.h,),
                          ExercisesTile(
                            color: Colors.orange,
                            icon: Icon(
                              Icons.favorite,
                              color: Colors.white,
                            ),
                            nameOfExer: 'Favorite Contacts',
                            numOfExer: 7,
                          ),
                          ExercisesTile(
                            color: Colors.blue,
                            icon: Icon(
                              Icons.person,
                              color: Colors.white,
                            ),
                            nameOfExer: 'Contacts',
                            numOfExer: 227,
                          ),
                          ExercisesTile(
                            color: Colors.pink,
                            icon: Icon(
                              Icons.message,
                              color: Colors.white,
                            ),
                            nameOfExer: 'Messages',
                            numOfExer: 1222,
                          ),
                          ExercisesTile(
                            color: Colors.green,
                            icon: Icon(
                              Icons.add,
                              color: Colors.white,
                            ),
                            nameOfExer: 'Add Contacts',
                            numOfExer: 2,
                          ),
                        ],
                      ),
                    ),
                  ],
                )
            ),
          ],
        ),
      ),
    );
  }
}
