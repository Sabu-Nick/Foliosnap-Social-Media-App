import 'package:flutter/material.dart';
import 'package:foliosnap_flutter_social_app/Screens/Login/loginscreen.dart';
import 'package:foliosnap_flutter_social_app/Widgets/uihelper.dart';

class SingUp extends StatelessWidget {
  @override


  TextEditingController usernametextcontroller = TextEditingController();
  TextEditingController emailtextcontroller = TextEditingController();
  TextEditingController passwordtextcontroller = TextEditingController();
  TextEditingController confrimwordtextcontroller = TextEditingController();


  Widget build(BuildContext context) {
   return Scaffold(
     body: Center(
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           
           UiHelper.CustomImage(imgurl: "Instagram.png"),
           Text("Create Your New Account",style: TextStyle(fontSize: 24,fontWeight:FontWeight.bold),),
           SizedBox(height: 5,),
           Text("Just Few Simple Step",style: TextStyle(fontSize: 14),),
          SizedBox(height: 24,),


           UiHelper.customTextField(controller: usernametextcontroller, text: '@User _name', toHide: false,),
           SizedBox(height: 10,),
           UiHelper.customTextField(controller: emailtextcontroller, text: 'Email', toHide: false, textinputtype: TextInputType.emailAddress),
           SizedBox(height: 10,),
           UiHelper.customTextField(controller: passwordtextcontroller, text: 'Password', toHide: true,),
           SizedBox(height: 10,),
           UiHelper.customTextField(controller: confrimwordtextcontroller, text: 'Comfrim Password', toHide: true),

           SizedBox(height:30,),
           UiHelper.CustomButton(callback: (){}, buttonname: "Sign Up"),
           SizedBox(height:15,),
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Text(
                 "Already have account?",
                 style: TextStyle(color: Colors.grey, fontSize: 16),
               ),
               UiHelper.CustomTextButtom(text: "Sign In.", callBack: (){
                 Navigator.pushReplacement(
                   context,
                   MaterialPageRoute(builder: (context) => LoginScreen()),
                 );
               })
             ],
           ),
           Text("Or"),
           
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               UiHelper.CustomImage(imgurl: 'fbIcon.png'),
               SizedBox(width: 5),
               UiHelper.CustomTextButtom(text: "Sign Up with Facebook", callBack: (){})
             ],
           ),


         ],
       ),
     ),
   );
  }
  
}