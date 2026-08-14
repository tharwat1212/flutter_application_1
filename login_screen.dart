import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(

          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),

          child: Column(
            children: [

              const SizedBox(height: 40),

              Image.asset(
                'assets/images/logo.png',
                width: 170,
              ),

              const SizedBox(height: 15),

              const Text(
                'Welcome Back!',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Sign in to continue your safe journey '
                'with Metro Safe',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 40),

              _label('Email or Phone Number'),

              _input(
                hint: 'Enter your email or phone',
                icon: Icons.person_outline,
              ),

              const SizedBox(height: 15),

              _label('Password'),

              TextField(
                obscureText: hidePassword,

                decoration: InputDecoration(
                  hintText: 'Enter your password',

                  prefixIcon: const Icon(
                    Icons.lock_outline,
                  ),

                  suffixIcon: IconButton(
                    onPressed: () {

                      setState(() {
                        hidePassword = !hidePassword;
                      });

                    },

                    icon: Icon(
                      hidePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                ),
              ),

              Align(
                alignment: Alignment.centerRight,

                child: TextButton(
                  onPressed: () {},

                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Color(0xff1264D8),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 5),

              SizedBox(
                width: double.infinity,
                height: 60,

                child: ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xff1264D8),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                  ),

                  child: const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Row(
                children: [

                  Expanded(child: Divider()),

                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10),

                    child: Text('or continue with'),
                  ),

                  Expanded(child: Divider()),

                ],
              ),

              const SizedBox(height: 20),

              Row(
                children: [

                  _socialButton(
                    'Google',
                    Icons.g_mobiledata,
                  ),

                  const SizedBox(width: 10),

                  _socialButton(
                    'Apple',
                    Icons.apple,
                  ),

                  const SizedBox(width: 10),

                  _socialButton(
                    'Facebook',
                    Icons.facebook,
                  ),

                ],
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  const Text(
                    "Don't have an account? ",
                  ),

                  GestureDetector(
                    onTap: () {

                      Navigator.pushNamed(
                        context,
                        '/signup',
                      );

                    },

                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Color(0xff1264D8),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {

    return Align(
      alignment: Alignment.centerLeft,

      child: Padding(
        padding: const EdgeInsets.only(
          bottom: 8,
        ),

        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _input({
    required String hint,
    required IconData icon,
  }) {

    return TextField(
      decoration: InputDecoration(
        hintText: hint,

        prefixIcon: Icon(icon),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }

  Widget _socialButton(
    String text,
    IconData icon,
  ) {

    return Expanded(
      child: OutlinedButton.icon(
        onPressed: () {},

        icon: Icon(icon),

        label: Text(text),

        style: OutlinedButton.styleFrom(
          minimumSize: const Size(
            0,
            50,
          ),

          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}