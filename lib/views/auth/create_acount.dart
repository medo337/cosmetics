import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';


class createAvcountView extends StatefulWidget {
  const createAvcountView({super.key});

  @override
  State<createAvcountView> createState() => _createAvcountViewState();
}

class _createAvcountViewState extends State<createAvcountView> {
  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xffD9D9D9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              children: [
                SizedBox(height: 20),
                Center(
                  child: Image.asset(
                    'assets/images/splash.png',
                    height: 62,
                    width: 67,
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  'Create Account',
                  style: TextStyle(
                    color: Color(0xff434C6D),
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 40,),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Expanded(
                    child: TextField(
                      keyboardType: TextInputType.phone,

                      decoration: InputDecoration(
                        labelText: 'Your Name',
                        hintText: 'Sara Samer',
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
                ),
                SizedBox(height: 25,),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Expanded(
                    child: TextField(
                      keyboardType: TextInputType.phone,

                      decoration: InputDecoration(
                        labelText: 'Email ',
                        hintText: 'amramer522@gmail.com',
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
                ),
                SizedBox(height: 10,),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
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
                ),
                SizedBox(height: 0,),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    obscureText: obscurePassword,

                    decoration: InputDecoration(
                      hintText: 'Create your password',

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
                ),
                 Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    obscureText: obscurePassword,

                    decoration: InputDecoration(
                      hintText: 'Confirm password',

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
                        // visibility_outlined
                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,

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
                ),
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
                      'Next',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Text(
                      "Have an account? ",
                      style: TextStyle(color: Color(0xff737791), fontSize: 10),
                    ),
                    SizedBox(width: 0,),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          color: Color(0xffD95D76),
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],

                ),
                SizedBox(height: 5,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
