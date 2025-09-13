import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login_signup_app/Pages/sign_up.dart';

import '../core/assets/app_images.dart';
import '../core/themes/app_colors.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController email = TextEditingController();
    TextEditingController password = TextEditingController();
    return Scaffold(
      body: Column(
        children: [
          Image.asset(AppImages.top),
          SizedBox(height: 40),
          Text(
            'Welcome Back',
            style: GoogleFonts.inter(
              textStyle: TextStyle(
                color: AppColors.aqu,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
          ),
          SizedBox(height: 20,),
          Text(
            'Login',
            style: GoogleFonts.poppins(
              textStyle: TextStyle(color: AppColors.black, fontSize: 16),
            ),
          ),
          SizedBox(height: 10,),
          Image.asset(AppImages.welcome),
          Padding(
            padding:EdgeInsets.symmetric(horizontal:30),
            child: TextField(
              controller: email,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                hintText:'Email',
                hintStyle:TextStyle(
                  color:AppColors.gray
                ),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.aqu,
                    width: 2
                  ),
                  borderRadius: BorderRadius.circular(7),
                )
              ),
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding:EdgeInsets.symmetric(horizontal:30),
            child: TextField(
              controller: password,
              decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.white,
                  hintText:'Password',
                  suffixIcon: Icon(Icons.visibility,color: AppColors.gray,),
                  hintStyle:TextStyle(
                      color:AppColors.gray
                  ),
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: AppColors.aqu,
                        width: 2
                    ),
                    borderRadius: BorderRadius.circular(7),
                  )
              ),
            ),
          ),
          SizedBox(height: 7,),
          Padding(
            padding: const EdgeInsets.only(left: 250),
            child: Text('Forget Password?',style: TextStyle(
              color: AppColors.aqu
            ),),
          ),
      SizedBox(height: 20,),
      Container(
        width: 199,
        height: 38,
        decoration: BoxDecoration(
            color: AppColors.aqu,
            borderRadius: BorderRadius.circular(10)
        ),
        child: Center(child: Text('Login',style:GoogleFonts.poppins(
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
          Text('Do not have account? '),
          GestureDetector(
            onTap: (){
              Navigator.push(context,MaterialPageRoute(builder: (builder)=>Signup()));
            },
            child: Text('Sign up',style:TextStyle(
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