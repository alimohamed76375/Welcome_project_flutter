import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login_signup_app/Pages/login.dart';
import 'package:login_signup_app/Pages/sign_up.dart';
import 'package:login_signup_app/core/assets/app_images.dart';
import 'package:login_signup_app/core/themes/app_colors.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.white,
      body: Column(
        children: [
          Image.asset(AppImages.top),
          SizedBox(height: 40),
          Text(
            'Welcome!',
            style: GoogleFonts.inter(
              textStyle: TextStyle(
                color: AppColors.aqu,
                fontWeight: FontWeight.bold,
                fontSize: 40,
              ),
            ),
          ),
          Text(
            'Find the things that you Love!',
            style: GoogleFonts.poppins(
              textStyle: TextStyle(color: AppColors.black, fontSize: 16),
            ),
          ),
          SizedBox(height: 70),
          Image.asset(AppImages.welcome),
          SizedBox(height: 30,),
          GestureDetector(
            onTap: (){
              Navigator.push(context,MaterialPageRoute(builder:(context)=>Signup()));
            },
            child: Container(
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
          ) ,
          SizedBox(height: 20,),
          GestureDetector(
            onTap: (){
              Navigator.push(context,MaterialPageRoute(builder:(context)=>Login()));
            },
            child: Container(
              width: 199,
              height: 38,
              decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.aqu,
                  width: 2
                )
              ),
              child: Center(child: Text('Login',style:GoogleFonts.poppins(
                textStyle: TextStyle(color: AppColors.aqu,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              )
              ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
