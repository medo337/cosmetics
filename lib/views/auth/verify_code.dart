import 'package:flutter/material.dart';

class verifyCodeView extends StatefulWidget {
  const verifyCodeView({super.key});

  @override
  State<verifyCodeView> createState() => _verifyCodeViewState();
}

class _verifyCodeViewState extends State<verifyCodeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffD9D9D9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 40),
              Center(
                child: Image.asset(
                  'assets/images/splash.png',
                  height: 62,
                  width: 67,
                ),
              ),
              SizedBox(height: 40),
              Text(
                'Verify Code',
                style: TextStyle(
                  color: Color(0xff434C6D),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 40),
              Text(
                'We just sent a 4-digit verification code to\n your email amramer522@gmail.com. Enter\n the code in the box below to continue.',
                style: TextStyle(
                  color: Color(0xff8E8EA9),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 40),
              Align(
                alignment: AlignmentDirectional.centerStart,

                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  child: Text(
                    'Edit the number',
                    style: TextStyle(
                      color: Color(0xffD75D72),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 33,
                    width: 33,
                    child: TextField(
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      decoration: InputDecoration(
                        counterText: '',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Color(0xffD95D76),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: Color(0xffD95D76),
                          )
                        )
                      ),
                    ),
                  ),
                  SizedBox(width: 12,),
                  SizedBox(
                    height: 33,
                    width: 33,
                    child: TextField(
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      decoration: InputDecoration(
                          counterText: '',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: Color(0xffD95D76),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: Color(0xffD95D76),
                              )
                          )
                      ),
                    ),
                  ),
                  SizedBox(width: 12,),
                  SizedBox(
                    height: 33,
                    width: 33,
                    child: TextField(
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      decoration: InputDecoration(
                          counterText: '',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: Color(0xffD95D76),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: Color(0xffD95D76),
                              )
                          )
                      ),
                    ),
                  ),
                  SizedBox(width: 12,),
                  SizedBox(
                    height: 33,
                    width: 33,
                    child: TextField(
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      decoration: InputDecoration(
                          counterText: '',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: Color(0xffD95D76),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: Color(0xffD95D76),
                              )
                          )
                      ),
                    ),
                  ),
          
                ],
              ),
              SizedBox(height: 43,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 13),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
          
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: "Didn't receive a code? ",
                            style: TextStyle(
                              color: Color(0xff434C6D),
                              fontSize: 12,
                              fontWeight: FontWeight.w500
                            ),
                          ),
                          TextSpan(
                            text: 'Resend',
                            style: TextStyle(
                              color: Color(0x72D75D72),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
          
                    const Text(
                      '0:36',
                      style: TextStyle(
                        color: Color(0xff9A9BB5),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
          
              ),
              SizedBox(height: 113,),
              SizedBox(
                width: 268,
                height: 65,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffD75D72),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(60),
                    ),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(
                      color: Colors.white,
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
    );
  }
}
