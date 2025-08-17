import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mobile_app3/features/repositories/splash_rep.dart';
import 'package:mobile_app3/features/splash/bloc/splash_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final _splashBloc = SplashBloc(SplashRep());

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..forward();

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    Future.delayed(const Duration(seconds: 3), () {
      _splashBloc.add(SplashShowEvent());
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      bloc: _splashBloc,
      listener: (context, state) {
        if (state.isLogined) {
          Navigator.of(context).pushReplacementNamed('/menu');
        } else {
          Navigator.of(context).pushReplacementNamed('/auth');
        }
      },
      child: Scaffold(
        body: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Stack(
              children: [
                Positioned.fill(
                  child: ClipPath(
                    clipper: OvalBottomClipper(progress: _animation.value),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color.fromRGBO(186, 224, 255, 1),
                            Color.fromRGBO(105, 121, 248, 1),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    height: 180,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SvgPicture.asset(
                          'lib/assets/logo/gestia_logo.svg',
                          width: 95,
                          height: 78,
                        ),
                        Text(
                          'ГЕСТИЯ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 6.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}

class OvalBottomClipper extends CustomClipper<Path> {
  final double progress;

  OvalBottomClipper({required this.progress});

  @override
  Path getClip(Size size) {
    final path = Path();

    double height = size.height * progress + 300;

    path.moveTo(0, 0);

    double curveStart = height - 200;
    double controlPointY = height - 100;

    path.lineTo(0, curveStart);

    path.quadraticBezierTo(
      size.width / 2,
      controlPointY,
      size.width,
      curveStart,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(OvalBottomClipper oldClipper) =>
      oldClipper.progress != progress;
}
