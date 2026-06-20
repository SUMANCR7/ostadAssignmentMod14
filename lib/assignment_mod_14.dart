import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class Module_Assign_14 extends StatefulWidget {
  const Module_Assign_14({super.key});

  @override
  State<Module_Assign_14> createState() => _Module_Assign_14State();
}

class _Module_Assign_14State extends State<Module_Assign_14> {
  //--------This is for shimmer-----------//
  bool isloading = true;

  //----------Custom dialog--------------//
  void showAlertDialog(){
    showDialog(
        barrierDismissible: false,
        context: context, builder: (context)=>AlertDialog(

      title: Row(
        children: [
          Icon(Icons.school,size: 40,color: Colors.indigo.shade900,),
          SizedBox(width: 10,),
          Text('Student Details',style: TextStyle(fontSize: 25,color: Colors.black,fontWeight: .bold),),
          
        ],
      ),

      content:
      Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Row(
            children: [
              Icon(Icons.person,size: 30,color: Colors.indigo.shade900,),
              SizedBox(width: 10,),
              RichText(text: TextSpan(
                text: 'Name: ',style: TextStyle(fontSize: 25,fontWeight: .bold,color: Colors.black),
                children: [
                  TextSpan(
                    text: 'Mike Rack',style: TextStyle(fontSize: 20,color: Colors.black87),
                  )
                ]
              ))
            ],
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              Icon(Icons.badge,size: 30,color: Colors.indigo.shade900,),
              SizedBox(width: 10,),
              RichText(text: TextSpan(
                text: 'ID: ',style: TextStyle(fontSize: 25,fontWeight: .bold,color: Colors.black),
                children: [
                  TextSpan(
                    text: 'STU-2025-0042',style: TextStyle(fontSize: 20,color: Colors.black87),
                  )
                ]
              ))
            ],
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              Icon(Icons.domain,size: 30,color: Colors.indigo.shade900,),
              SizedBox(width: 15,),
              Expanded(
                child: RichText(text: TextSpan(
                  text:'Dept: ',style: TextStyle(fontSize: 25,fontWeight: .bold,color: Colors.black),
                  children: [
                    TextSpan(
                      text: 'Computer Science & Engineering',style: TextStyle(fontSize: 20,color: Colors.black87),
                
                    )
                  ]
                )),
              )
            ],
          ),
        ],
      ),
      
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text('Close',style: TextStyle(fontSize: 18),))
      ],



    ));
  }

  //-------init State-------------//
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
//--------------for shimmer loading time-----------//
    Future.delayed(const Duration(seconds: 3),(){
      if(mounted){
        setState(() {
          isloading  = false;
        });
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      //--------------AppBar section---------------//
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Student Profile',style: TextStyle(fontSize: 25,fontWeight: .bold),),
        centerTitle: true,
      ),

      //-------------body section-------------------//
      body: Center(
        child: isloading
            ? buildShimmerLoading()
            : buildProfileCard(),
      ),
      
      
    );
  }
//-------------shimmer-----------------//
 Widget buildShimmerLoading() {
    return Shimmer.fromColors(
        child: buildProfileCard(),
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100);
  }
//------------shimmer---------------//
  Widget buildProfileCard() {
    return Container(
     decoration: BoxDecoration(
       boxShadow: [
         BoxShadow(color: Colors.black26, offset: Offset(0, 5),blurRadius: 5,spreadRadius: 1),
       ],
       borderRadius: BorderRadius.circular(15),
       color: Colors.white,
     ),
     height: 330.w,
     width: 250.h,
      padding: const EdgeInsets.all(20),

      child: Column(
          children: [
        Container(
          child: Column(
            children: [
              Positioned(
                //-------------badge-------------//
                child: Badge(
                  alignment: Alignment.topRight,offset: Offset(-15.sp, 2.sp),
                  backgroundColor: Colors.red,
                  label: Text('New',style: TextStyle(fontSize: 10.sp,),),

                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
               //----------CircleAvatar----------------------//
                  child: CircleAvatar(
                    backgroundColor: Colors.blue[50],
                    radius: 45,
                    child: Icon(Icons.person,size: 50,color: Colors.indigo.shade900,),
                  ),
                ),
              ),
              SizedBox(height: 10,),
              //-----------------Text section-----------------------//
              Text('Mike Rack',style: TextStyle(fontSize: 26.sp,fontWeight: .bold,color: Colors.indigo.shade900),),

              Text('ID: STU-2025-0042',style: TextStyle(fontSize: 20.sp,fontWeight: .w600,color: Colors.grey),),

              Text('Computer Science & Engineering',style: TextStyle(fontSize: 15.sp,color: Colors.grey,fontWeight: .w400),),

              SizedBox(height: 24.h,),

             //---------------Button section  (View Details)------------//
              OutlinedButton(

                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: Colors.indigo.shade900,
                    foregroundColor: Colors.white,
                  ),

                  onPressed: (){
                    showAlertDialog();
                  },
                  child:  Row(

                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.info_outline,color: Colors.white,),
                      SizedBox(width: 10.w,),
                      Text('View Details',style: TextStyle(fontWeight: .w600),),
                    ],
                  )),
              SizedBox(height: 6.h,),

              //-------------Button section (Mark Present)----------//
              OutlinedButton(

                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.green,width: 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),

                    foregroundColor: Colors.green,
                  ),

                  onPressed: (){
                    //--------------Snackbar section--------------//
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content:
                      Row(
                        children: [
                          Text('Mike Rack marked as Present'),
                          SizedBox(width: 5,),
                          Icon(Icons.check_box,color: Colors.green,)
                        ],

                      ),duration: Duration(seconds: 10),
                      )
                    );
                  },
                  child:  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle_outline,color: Colors.green,),
                      SizedBox(width: 10.w,),
                      Text('Mark Present',style: TextStyle(fontWeight: .w600),),
                    ],
                  )),

            ],
          ),

        ),
      ]),


    );
  }

}
