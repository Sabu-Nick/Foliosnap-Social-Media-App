import 'package:flutter/material.dart';
import 'package:foliosnap_flutter_social_app/Widgets/uihelper.dart';

import '../SingUp/singupscreen.dart';

class LoginScreen extends StatelessWidget {
  @override
  // Text Fild Controler
  TextEditingController emailTextEditingController = TextEditingController();
  TextEditingController passwordTextEditingController = TextEditingController();

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 20,right: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UiHelper.CustomImage(imgurl: "Instagram Logo.png"),
              SizedBox(height: 20),
              UiHelper.customTextField(
                controller: emailTextEditingController,
                text: "Email",
                toHide: false,
              ),
              SizedBox(height: 10),
              UiHelper.customTextField(
                controller: passwordTextEditingController,
                text: "Password",
                toHide: true,
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  UiHelper.CustomTextButtom(
                    text: "Forgot password?",
                    callBack: () {},
                  ),
                ],
              ),
              SizedBox(height: 15),
              UiHelper.CustomButton(buttonname: "Login", callback: () {}),

              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UiHelper.CustomImage(imgurl: 'fbIcon.png'),
                  SizedBox(width: 5),
                  Text("Log in with Facebook", style: TextStyle(fontSize: 16)),
                ],
              ),
              SizedBox(height: 25),
              Text("OR"),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don’t have an account?",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  UiHelper.CustomTextButtom(text: "Sign up.", callBack: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SingUp()),
                    );
                  })
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
