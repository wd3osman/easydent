import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;


  @override
  void initState() {
    super.initState();


    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );


    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );


    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );


    _controller.forward();


    _initializeApp();

  }



  Future<void> _initializeApp() async {

    await Future.delayed(
      const Duration(seconds: 3),
    );


    if(!mounted) return;


    Navigator.pushReplacementNamed(
      context,
      '/onboarding',
    );

  }



  @override
  void dispose() {

    _controller.dispose();

    super.dispose();

  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,


      body: Center(

        child: FadeTransition(

          opacity: _fadeAnimation,


          child: ScaleTransition(

            scale: _scaleAnimation,


            child: Column(

              mainAxisSize: MainAxisSize.min,


              children: [


                Image.asset(
                  'assets/images/logotransparent.png',
                  width: 180,
                ),


                const SizedBox(height: 35),



                SizedBox(

                  width: 180,


                  child: ClipRRect(

                    borderRadius:
                    BorderRadius.circular(20),


                    child: AnimatedBuilder(

                      animation: _controller,


                      builder: (context, child) {


                        return LinearProgressIndicator(

                          minHeight: 6,


                          value:
                          _controller.value,


                          backgroundColor:
                          Colors.grey.shade200,


                          color:
                          const Color(0xFF0E8C8B),

                        );


                      },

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