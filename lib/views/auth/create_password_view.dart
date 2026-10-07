import 'package:flutter/material.dart';

class CreatePasswordView extends StatefulWidget {
  const CreatePasswordView({super.key});

  @override
  State<CreatePasswordView> createState() => _CreatePasswordViewState();
}

class _CreatePasswordViewState extends State<CreatePasswordView> {
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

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
                Image.asset('assets/images/splash.png', width: 67, height: 62),

                SizedBox(height: 40),

                // Title
                Text(
                  'Create Password',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff434C6D),
                  ),
                ),

                SizedBox(height: 40),

                // Description
                Text(
                  'The password should have at least\n'
                  '6 characters.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                    color: Color(0xff8E8EA9),
                  ),
                ),

                SizedBox(height: 80),

                // New Password
                TextField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  cursorColor: Color(0xff8E8EA9),
                  decoration: InputDecoration(
                    hintText: 'New password',
                    hintStyle: TextStyle(
                      fontSize: 12,
                      color: Color(0xff8E8EA9),
                      fontWeight: FontWeight.w400,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                      icon: Icon(
                        hidePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 18,
                        color: Color(0xff8E8EA9),
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 13,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xffB9C0D5)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(7),
                      borderSide: BorderSide(color: Color(0xffB9C0D5)),
                    ),
                  ),
                ),

                SizedBox(height: 12),

                // Confirm Password
                TextField(
                  controller: confirmPasswordController,
                  obscureText: hideConfirmPassword,
                  cursorColor: Color(0xff8E8EA9),
                  decoration: InputDecoration(
                    hintText: 'Confirm password',
                    hintStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff8E8EA9),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          hideConfirmPassword = !hideConfirmPassword;
                        });
                      },
                      icon: Icon(
                        hideConfirmPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 18,
                        color: Color(0xff8E8EA9),
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 13,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Color(0xffB9C0D5)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(7),
                      borderSide: BorderSide(color: Color(0xffB9C0D5)),
                    ),
                  ),
                ),

                SizedBox(height: 71.88),

                // Confirm Button
                SizedBox(
                  width: 268,
                  height: 65,
                  child: ElevatedButton(
                    onPressed: () {
                      showPasswordCreatedDialog(context);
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
                      'Confirm',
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

  void showPasswordCreatedDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        SizedBox(height: 30);
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            width: 360,
            height: 343,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: BoxDecoration(
              color: Color(0xffD9D9D9),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Check Circle
                Container(
                  width: 85,
                  height: 85,
                  decoration: BoxDecoration(
                    color: Color(0xffE9A1AF),
                    shape: BoxShape.circle,
                  ),
                  padding: EdgeInsets.all(7),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xffD75D72),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.check, color: Colors.white, size: 32),
                  ),
                ),

                SizedBox(height: 26),

                // Title
                Text(
                  'Password Created!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff434C6D),
                  ),
                ),

                SizedBox(height: 5),

                // Description
                Text(
                  'Congratulations! Your password\n'
                  'has been successfully created',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                    color: Color(0xff8E8EA9),
                  ),
                ),

                SizedBox(height: 26),

                // Return Button
                SizedBox(
                  width: 268,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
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
                      'Return to login',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xffFFFFFF),
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                  ),
                ),
                SizedBox(height: 2,)
              ],
            ),
          ),
        );
      },
    );
  }
}
