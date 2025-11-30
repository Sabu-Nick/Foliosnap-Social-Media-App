import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UiHelper {
  static CustomTextButtom({required String text, required VoidCallback callBack}) {
    return Padding(
      padding: const EdgeInsets.only(right: 0),
      child: TextButton(
        onPressed: () {
          callBack();
        },
        child: Text(text, style: TextStyle(fontSize: 16, color: Colors.blue)),
      ),
    );
  }

  static customTextField({
    required TextEditingController controller,
    required String text,
    required bool toHide,
    TextInputType? textinputtype,
  }) {
    return Container(
      height: 50,
      width: 400,

      decoration: BoxDecoration(
        color: Color(0XFF121212),
        border: Border.all(color:Colors.white24),
        borderRadius: BorderRadius.circular(5),
      ),

      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: TextField(
          controller: controller,
          obscureText: toHide,
          keyboardType: textinputtype,
          decoration: InputDecoration(
            hintText: text,
            hintStyle: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.normal,
              color: Colors.grey.shade400,
            ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  static CustomImage({required String imgurl}) {
    return Image.asset("assets/images/$imgurl");
  }

  static CustomButton({
    required VoidCallback callback,
    required String buttonname,
  }) {
    return SizedBox(
      height: 50,
      width: 400,
      child: ElevatedButton(
        onPressed: () {
          callback();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        child: Center(
          child: Text(
            buttonname,
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }

}
