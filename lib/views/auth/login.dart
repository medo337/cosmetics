import 'package:cosmetics_1/core/logic/helper_methods.dart';
import 'package:cosmetics_1/views/auth/create_acount.dart';
import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';

class LoginView extends StatefulWidget {

  const LoginView({super.key});


  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {

  bool obscurePassword = true;

  @override

  Widget build(BuildContext context) {
    goTo(page: createAvcountView(),keepHistory: true);
    return Scaffold(
      backgroundColor: const Color(0xffD9D9D9),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),

            child: Column(
              children: [
                const SizedBox(height: 35),

                // ================= IMAGES =================
                SizedBox(
                  height: 270,
                  width: double.infinity,

                  child: Stack(
                    alignment: Alignment.center,

                    children: [
                      // الأزرق - تحت خالص
                      Positioned(
                        left: 40,
                        top: 10,
                        child: ClipRRect(
                          // borderRadius: BorderRadius.circular(50),
                          child: Image.asset(
                            'assets/images/login_img.png',
                            height:240,
                            width: 284,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 5),

                // ================= TITLE =================
                const Text(
                  'Login Now',
                  style: TextStyle(
                    color: Color(0xff434C6D),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // ================= SUBTITLE =================
                const Text(
                  'Please enter the details below to continue',
                  style: TextStyle(
                    color: Color(0xff9A9BB5),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                const SizedBox(height: 35),

                // ================= PHONE =================
                Row(
                  children: [
                    Container(
                      height: 55.06,
                      width: 72.82,
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xffAEB1C4)),
                        borderRadius: BorderRadius.circular(8),
                      ),

                      child: CountryCodePicker(
                        onChanged: (country) {
                          print(country.dialCode);
                        },

                        initialSelection: 'EG',

                        favorite: const ['EG', 'SA', 'AE'],

                        showCountryOnly: true,
                        showOnlyCountryWhenClosed: false,

                        alignLeft: false,

                        padding: EdgeInsets.zero,

                        textStyle: const TextStyle(
                          color: Color(0xff62677F),

                          fontSize: 11,
                        ),
                      ),
                    ),

                    const SizedBox(width: 5),

                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.phone,

                        decoration: InputDecoration(
                          labelText: 'Phone Number',
                          hintText: '01020304050',
                          labelStyle: const TextStyle(
                            color: Color(0xff9A9BB5),
                            fontSize: 14,
                            fontWeight: FontWeight.w400
                          ),

                          floatingLabelStyle: const TextStyle(
                            color: Color(0xff9A9BB5),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,

                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: Color(0xffAEB1C4),
                            ),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: Color(0xffAEB1C4),
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: Color(0xffAEB1C4),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // ================= PASSWORD =================
                TextField(
                  obscureText: obscurePassword,

                  decoration: InputDecoration(
                    hintText: 'Your Password',

                    hintStyle: const TextStyle(
                      color: Color(0xff9A9BB5),
                      fontSize: 11,
                    ),

                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },

                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,

                        color: const Color(0xff8F93A9),

                        size: 20,
                      ),
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),

                      borderSide: const BorderSide(color: Color(0xffAEB1C4)),
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),

                      borderSide: const BorderSide(color: Color(0xffAEB1C4)),
                    ),
                  ),
                ),

                // ================= FORGET PASSWORD =================
                Align(
                  alignment: AlignmentDirectional.centerEnd,

                  child: TextButton(
                    onPressed: () {},

                    child: const Text(
                      'Forget Password?',

                      style: TextStyle(color: Color(0xffD95D76), fontSize: 10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // ================= LOGIN BUTTON =================
                SizedBox(
                  width: 268,
                  height: 65,

                  child: ElevatedButton(
                    onPressed: () {},

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffD95D76),

                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(60),
                      ),
                    ),

                    child: const Text(
                      'Login',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                ),

                const SizedBox(height: 65),

                // ================= REGISTER =================
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(color: Color(0xff737791), fontSize: 10),
                    ),
                    SizedBox(width: 0,),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Register',
                        style: TextStyle(
                          color: Color(0xffD95D76),
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
