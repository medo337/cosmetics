import 'package:flutter/material.dart';
import 'create_password_view.dart';


class VerifyCodeView extends StatefulWidget {
  const VerifyCodeView({super.key});

  @override
  State<VerifyCodeView> createState() => _VerifyCodeViewState();
}

class _VerifyCodeViewState extends State<VerifyCodeView> {
  final TextEditingController code1Controller = TextEditingController();
  final TextEditingController code2Controller = TextEditingController();
  final TextEditingController code3Controller = TextEditingController();
  final TextEditingController code4Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffD9D9D9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 13),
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
                        color: Color(0x0D101010),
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
                  height: 62,
                ),

                SizedBox(height: 40),

                // Title
                Text(
                  'Verify Code',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff434C6D),
                  ),
                ),

                SizedBox(height: 40),

                // Description
                Text(
                  'We just sent a 4-digit verification code to\n'
                      '+20 1022658997. Enter the code in the box\n'
                      'below to continue.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                    color: Color(0xff8E8EA9),
                  ),
                ),

                SizedBox(height: 40),
                // Edit Number
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Edit the number',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xffD75D72),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Code Fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    codeBox(code1Controller),
                    SizedBox(width: 12),
                    codeBox(code2Controller),
                    SizedBox(width: 12),
                    codeBox(code3Controller),
                    SizedBox(width: 12),
                    codeBox(code4Controller),
                  ],
                ),

                SizedBox(height: 43),

                // Resend
                Row(
                  children: [
                    Text(
                      "Didn't receive a code? ",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff434C6D),
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        // Resend code
                      },
                      child: Text(
                        'Resend',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0x72D75D72),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    Spacer(),

                    Text(
                      '0:36',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff8E8EA9),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 113),

                // Done Button
                SizedBox(
                  width: 268,
                  height: 65,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreatePasswordView(),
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
                      'Done',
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

  Widget codeBox(TextEditingController controller) {
    return SizedBox(
      width: 45,
      height: 45,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        cursorColor: Color(0xffD75D72),
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xff434C6D),
        ),
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(
              color: Color(0x665A669066),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(
              color: Color(0xffD75D72),
            ),
          ),
        ),
      ),
    );
  }
}