import 'package:flutter/material.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),

          child: Column(
            children: [

              const SizedBox(height: 25),

              // Logo
              Image.asset(
                'assets/images/logo.png',
                height: 100,
              ),

              const SizedBox(height: 15),

              const Text(
                'Your Safety Is Our Priority',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Smart monitoring and instant alerts '
                'for a safer metro experience',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: Image.asset(
                  'assets/images/onboarding1.png',
                  fit: BoxFit.contain,
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  _dot(true),
                  _dot(false),
                  _dot(false),
                  _dot(false),
                  _dot(false),

                ],
              ),

              const SizedBox(height: 20),

              _nextButton(context),

              const SizedBox(height: 10),

              _skipButton(context),

              const SizedBox(height: 20),

            ],
          ),
        ),
      ),
    );
  }

  Widget _dot(bool active) {

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),

      width: active ? 20 : 10,
      height: 10,

      decoration: BoxDecoration(
        color: active
            ? const Color(0xff1264D8)
            : Colors.grey.shade300,

        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  Widget _nextButton(BuildContext context) {

    return SizedBox(
      width: double.infinity,
      height: 58,

      child: ElevatedButton(
        onPressed: () {

          Navigator.pushNamed(
            context,
            '/onboarding2',
          );

        },

        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff1264D8),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),

        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Text(
              'Next',
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
              ),
            ),

            SizedBox(width: 15),

            Icon(
              Icons.arrow_forward,
              color: Colors.white,
            ),

          ],
        ),
      ),
    );
  }

  Widget _skipButton(BuildContext context) {

    return SizedBox(
      width: double.infinity,
      height: 58,

      child: OutlinedButton(
        onPressed: () {

          Navigator.pushReplacementNamed(
            context,
            '/login',
          );

        },

        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: Colors.grey.shade300,
          ),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),

        child: const Text(
          'Skip',
          style: TextStyle(
            fontSize: 20,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}