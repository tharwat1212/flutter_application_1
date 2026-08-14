import 'package:flutter/material.dart';

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 30),

              const Text(
                'AI-Powered\nSmart Monitoring',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Advanced AI and surveillance cameras '
                'detect suspicious activities in real-time.',
                style: TextStyle(
                  fontSize: 17,
                  color: Colors.grey,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: Image.asset(
                  'assets/images/onboarding2.png',
                  fit: BoxFit.contain,
                ),
              ),

              _dots(),

              const SizedBox(height: 20),

              _next(context),

              const SizedBox(height: 10),

              _skip(context),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dots() {

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        _dot(false),
        _dot(true),
        _dot(false),
        _dot(false),
        _dot(false),

      ],
    );
  }

  Widget _dot(bool active) {

    return Container(
      margin: const EdgeInsets.all(4),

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

  Widget _next(BuildContext context) {

    return SizedBox(
      width: double.infinity,
      height: 58,

      child: ElevatedButton(
        onPressed: () {

          Navigator.pushNamed(
            context,
            '/onboarding3',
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

  Widget _skip(BuildContext context) {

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