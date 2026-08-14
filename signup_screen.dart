import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  bool isCitizen = true;
  bool locationEnabled = true;
  bool hidePassword = true;
  bool hideConfirmPassword = true;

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

              const SizedBox(height: 20),

              Image.asset(
                'assets/images/logo.png',
                width: 110,
              ),

              const SizedBox(height: 10),

              const Text(
                'Create Account',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text(
                'Sign up to start your safe journey '
                'with Metro Safe',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              _label('Language / اللغة'),

              _dropdown(
                value: 'English',
                items: const [
                  'English',
                  'Arabic',
                ],
              ),

              const SizedBox(height: 12),

              _label('Nationality / الجنسية'),

              _dropdown(
                value: 'Nationality',
                items: const [
                  'Nationality',
                  'Egyptian',
                  'Other',
                ],
              ),

              const SizedBox(height: 12),

              _label('Type citizen / نوع المواطن'),

              Row(
                children: [

                  Expanded(
                    child: ChoiceChip(
                      label: const Text(
                        'Citizen / مواطن',
                      ),

                      selected: isCitizen,

                      onSelected: (value) {

                        setState(() {
                          isCitizen = true;
                        });

                      },
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: ChoiceChip(
                      label: const Text(
                        'Foreigner / أجنبي',
                      ),

                      selected: !isCitizen,

                      onSelected: (value) {

                        setState(() {
                          isCitizen = false;
                        });

                      },
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 15),

              _label(
                'Enable Location Tracking / تفعيل التتبع',
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                ),

                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey,
                  ),

                  borderRadius:
                      BorderRadius.circular(15),
                ),

                child: Row(
                  children: [

                    const Icon(
                      Icons.location_on_outlined,
                    ),

                    const SizedBox(width: 8),

                    const Expanded(
                      child: Text(
                        'Allow Metro Safe to track your location',
                      ),
                    ),

                    Switch(
                      value: locationEnabled,

                      onChanged: (value) {

                        setState(() {
                          locationEnabled = value;
                        });

                      },
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 15),

              _label('Full Name / الاسم بالكامل'),

              _input(
                'Enter your full name',
                Icons.person_outline,
              ),

              _label('Email Address / البريد الإلكتروني'),

              _input(
                'Enter your email',
                Icons.email_outlined,
              ),

              _label('Phone number / رقم الهاتف'),

              _input(
                'Enter your Phone number',
                Icons.phone_outlined,
              ),

              _label('Password / كلمة المرور'),

              _passwordField(
                'Create a password',
                hidePassword,

                () {

                  setState(() {
                    hidePassword = !hidePassword;
                  });

                },
              ),

              _label(
                'Confirm Password / تأكيد كلمة المرور',
              ),

              _passwordField(
                'Confirm your password',
                hideConfirmPassword,

                () {

                  setState(() {
                    hideConfirmPassword =
                        !hideConfirmPassword;
                  });

                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xff1264D8),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(15),
                    ),
                  ),

                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Row(
                children: [

                  Expanded(child: Divider()),

                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10),

                    child: Text(
                      'or continue with',
                    ),
                  ),

                  Expanded(child: Divider()),

                ],
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  _social(
                    Icons.g_mobiledata,
                  ),

                  _social(
                    Icons.apple,
                  ),

                  _social(
                    Icons.facebook,
                  ),

                ],
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  const Text(
                    'Already have an account? ',
                  ),

                  GestureDetector(
                    onTap: () {

                      Navigator.pushReplacementNamed(
                        context,
                        '/login',
                      );

                    },

                    child: const Text(
                      'Log In',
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
          top: 8,
          bottom: 6,
        ),

        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _input(
    String hint,
    IconData icon,
  ) {

    return TextField(
      decoration: InputDecoration(
        hintText: hint,

        prefixIcon: Icon(icon),

        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
        ),
      ),
    );
  }

  Widget _passwordField(
    String hint,
    bool obscure,
    VoidCallback onPressed,
  ) {

    return TextField(
      obscureText: obscure,

      decoration: InputDecoration(
        hintText: hint,

        prefixIcon: const Icon(
          Icons.lock_outline,
        ),

        suffixIcon: IconButton(
          onPressed: onPressed,

          icon: Icon(
            obscure
                ? Icons.visibility_off
                : Icons.visibility,
          ),
        ),

        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
        ),
      ),
    );
  }

  Widget _dropdown({
    required String value,
    required List<String> items,
  }) {

    return DropdownButtonFormField<String>(
      value: value,

      items: items.map(
        (item) {

          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );

        },
      ).toList(),

      onChanged: (value) {},

      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(15),
        ),
      ),
    );
  }

  Widget _social(IconData icon) {

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 5,
      ),

      width: 75,
      height: 45,

      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade300,
        ),

        borderRadius:
            BorderRadius.circular(12),
      ),

      child: Icon(icon),
    );
  }
}