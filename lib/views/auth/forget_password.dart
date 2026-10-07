import 'package:flutter/material.dart';
import 'verify_code_view.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final TextEditingController phoneController = TextEditingController(
    text: '1022658997',
  );

  String countryCode = '+20';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffD9D9D9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 21),
            child: Column(
              children: [
                SizedBox(height: 40),

                // Back Button
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 30.41,
                      height: 31.69,
                      decoration: BoxDecoration(
                        color: Color(0x0D1010100D),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 20,
                        color: Color(0xff101010),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // Logo
                Image.asset(
                  'assets/images/splash.png',
                  width: 67,
                  height: 51.36,
                ),

                SizedBox(height: 45.32),

                // Title
                Text(
                  'Forget Password',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff434C6D),
                  ),
                ),

                SizedBox(height: 40),

                // Description
                Text(
                  'Please enter your phone number below\n'
                  'to recovery your password.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                    color: Color(0xff8E8EA9),
                  ),
                ),

                SizedBox(height: 45),

                // Phone Row
                Row(
                  children: [
                    // Country Code
                    Container(
                      height: 55.06,
                      width: 78.04,
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0x665A669066)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: countryCode,
                          isExpanded: true,
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            size: 18,
                            color: Color(0xff434C6D),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          items: [
                            DropdownMenuItem(value: '+20', child: Text('+20')),
                            DropdownMenuItem(
                              value: '+966',
                              child: Text('+966'),
                            ),
                            DropdownMenuItem(
                              value: '+971',
                              child: Text('+971'),
                            ),
                            // DropdownMenuItem(value: '+1', child: Text('+1')),
                          ],
                          onChanged: (value) {
                            setState(() {
                              countryCode = value!;
                            });
                          },
                        ),
                      ),
                    ),

                    SizedBox(width: 5),

                    // Phone Number
                    Expanded(
                      child: TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        cursorColor: Color(0x665A669066),
                        decoration: InputDecoration(
                          labelText: 'Phone Number',

                          floatingLabelBehavior: FloatingLabelBehavior.auto,
                          labelStyle: TextStyle(
                            color: Color(0xffA3A8C0),
                            fontSize: 12,
                          ),
                          floatingLabelStyle: TextStyle(
                            color: Color(0xff8E8EA9),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          filled: true,

                          fillColor: Color(0xffD9D9D9),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 16,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Color(0x665A669066)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: BorderSide(color: Color(0xffB9C0D5)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 56),

                // Next Button
                SizedBox(
                  width: 268,
                  height: 65,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const VerifyCodeView(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xffD75D72),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(60),
                      ),
                    ),
                    child: Text(
                      'Next',
                      style: TextStyle(
                        color: Color(0xffFFFFFF),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
