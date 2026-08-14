import 'package:flutter/material.dart';

class Onboarding5 extends StatelessWidget {
  const Onboarding5({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              const SizedBox(height: 30),

              Expanded(
                child: Image.asset(
                  'assets/images/onboarding5.png',
                  fit: BoxFit.contain,
                ),
              ),

              _dots(),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 58,

                child: ElevatedButton(
                  onPressed: () {

                    Navigator.pushReplacementNamed(
                      context,
                      '/login',
                    );

                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xff1264D8),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(30),
                    ),
                  ),

                  child: const Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,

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
              ),

              const SizedBox(height: 10),

              SizedBox(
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
              ),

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
        _dot(false),
        _dot(false),
        _dot(false),
        _dot(true),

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
}