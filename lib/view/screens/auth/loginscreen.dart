import 'package:flutter/material.dart';
import 'package:nga/core/constants/app_strings.dart';
import 'package:nga/core/theme/app_colors.dart';
import 'package:nga/core/theme/app_text_styles.dart';
import 'package:nga/view/widgets/custombutton.dart';
import 'package:nga/view/widgets/customtextfield.dart';



class LoginScreen extends StatefulWidget{
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
  extends State<LoginScreen>{

  //State variables

  final GlobalKey<FormState> formKey =
      GlobalKey<FormState>();

  final TextEditingController mobileController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool isLoading = false;

  @override
  void dispose(){
    mobileController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async{
    if(!formKey.currentState!.validate()){
      return;
    }

    setState(() {
      isLoading = true;
    });

    try{
      // API call

    } catch(e){
      // Handle API
      debugPrint('Login Error: $e',);
    }finally{
      setState(() {
        isLoading =false;
      });
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: formKey,
              child:  Column(
                children: [
                  const SizedBox(height: 30),
                  //Logo

                  const Text(
                    AppStrings.appName,
                    style: AppTextStyles.brandLogo,
                  ),

                  const SizedBox(height: 40,),

                  const Text(
                    AppStrings.welcomeBack,
                    style: AppTextStyles.displayTitle,
                  ),

                  const SizedBox(height: 12,),

                  const Text(
                    AppStrings.loginToContinue,
                    style: AppTextStyles.authSubtitle,
                  ),

                  const SizedBox(height: 40,),

                  //mobile Number

                  CustomTextField(
                    controller: mobileController,
                    hintText: AppStrings.mobileNumberHint,
                    prefixIcon: Icons.phone,
                    keyboardType: TextInputType.phone,

                    validator:
                    (value){

                      if(value == null || value.isEmpty){
                        return AppStrings.mobileNumberEmptyError;
                      }

                      if(value.length !=10){
                        return AppStrings.mobileNumberInvalidError;
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20,),

                  //Password

                  CustomTextField(
                    controller: passwordController,
                    hintText: AppStrings.passwordHint,
                    obscureText: true,
                    prefixIcon: Icons.lock,

                    validator:(value){
                      if(value == null || value.isEmpty){
                        return AppStrings.passwordEmptyError;
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 10,),

                  Align(
                    alignment: Alignment.centerRight,

                    child: TextButton(
                        onPressed: () {},
                        child: const Text(AppStrings.forgotPassword),
                    ),
                  ),

                  const SizedBox(height: 20,),

                  CustomButton(
                      text: AppStrings.loginButton,
                      onPressed: login,
                      backgroundColor: AppColors.primary,
                      textColor: AppColors.white,
                      borderWidth: 1,
                      borderRadius: 12,
                      elevation: 2,
                      isLoading: isLoading,

                  ),

                  const SizedBox(height: 40,),

                  Row(
                    children: [
                      const Expanded(
                          child: Divider(),
                      ),

                      Padding(
                        padding:
                            const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                        child: const Text(
                          AppStrings.orSeparator,
                        ),
                      ),
                      const Expanded(
                        child: Divider(),
                      )
                    ],
                  ),

                  const SizedBox(height: 30,),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(AppStrings.newUserPrompt),
                      TextButton(onPressed: (){},
                          child: const Text(
                            AppStrings.createAccount,
                          ),
                      ),
                    ],
                  )


                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}