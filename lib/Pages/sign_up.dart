import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login_signup_app/Pages/login.dart';

import '../core/assets/app_images.dart';
import '../core/themes/app_colors.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController firstname = TextEditingController();
    TextEditingController lastname = TextEditingController();
    TextEditingController email = TextEditingController();
    TextEditingController Phone = TextEditingController();
    TextEditingController Password = TextEditingController();
    TextEditingController Confirm = TextEditingController();

    return Scaffold(
      body: Column(
        children: [
          Image.asset(AppImages.top),
          SizedBox(height: 40),
          Text(
            'Create Account',
            style: GoogleFonts.inter(
              textStyle: TextStyle(
                color: AppColors.aqu,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
          ),
          Text(
            'Enter Your personal data',
            style: GoogleFonts.poppins(
              textStyle: TextStyle(color: AppColors.black, fontSize: 16),
            ),
          ),
          SizedBox(height: 40),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: firstname,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                hintText: 'First Name',
                hintStyle: TextStyle(color: AppColors.gray),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: lastname,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                hintText: 'Last Name',
                hintStyle: TextStyle(color: AppColors.gray),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: email,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                hintText: 'Email',
                hintStyle: TextStyle(color: AppColors.gray),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: Phone,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                hintText: 'Phone',
                hintStyle: TextStyle(color: AppColors.gray),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: Password,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                hintText: 'Password',
                suffixIcon: Icon(Icons.visibility,color: AppColors.gray,),
                hintStyle: TextStyle(color: AppColors.gray),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: Confirm,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                hintText: 'Confirm Password',
                suffixIcon: Icon(Icons.visibility,color: AppColors.gray,),
                hintStyle: TextStyle(color: AppColors.gray),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.aqu, width: 2),
                ),
              ),
            ),
          ),
          SizedBox(height: 40,),
          Container(
            width: 199,
            height: 38,
            decoration: BoxDecoration(
                color: AppColors.aqu,
                borderRadius: BorderRadius.circular(10)
            ),
            child: Center(child: Text('Sign up',style:GoogleFonts.poppins(
              textStyle: TextStyle(color: AppColors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            )
            ),
            ),
          ),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Alreay have an account? '),
              GestureDetector(
                onTap: (){
                  Navigator.push(context,MaterialPageRoute(builder: (builder)=>Login()));
                },
                child: Text('Login',style:TextStyle(
                  color: AppColors.blue
                ),),
              )
            ],
          )
        ],
      ),
    );
  }
}
